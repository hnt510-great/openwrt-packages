# SPDX-License-Identifier: GPL-2.0-only
"""Resolve the native PlatformIO environment from OpenWrt's verified downloads."""

import json
from pathlib import Path
import re
import shutil
from zipfile import ZipFile

from platformio.package.manager.core import get_core_package_dir
from platformio.package.manager.tool import ToolPackageManager
from platformio.package.meta import PackageSpec
from platformio.project.config import ProjectConfig


SOURCES = Path("native-sources").resolve()
FRAMEWORK = "5f100db1b33fb0c23f149fd47c9779abcfe1e09d"
WIFI = "92b064179165ea6333d26d3ddd23299ce6f4b048"


def archive(spec):
    github = re.fullmatch(
        r"https://github\.com/([\w.-]+)/([\w.-]+)/archive/(?:refs/tags/)?([\w.-]+)\.zip",
        spec,
    )
    if github:
        filename = "-".join(github.groups()) + ".zip"
    else:
        # Exact upstream sources corresponding to the four registry entries.
        filename = {
            "adafruit/Adafruit seesaw Library@1.7.9": "adafruit-Adafruit_Seesaw-1.7.9.zip",
            "lovyan03/LovyanGFX@1.2.21": "lovyan03-LovyanGFX-1.2.21.zip",
            "melopero/Melopero RV3028@1.2.0": "melopero-Melopero_RV-3028_Arduino_Library-1.2.0.zip",
            "rweather/Crypto@0.4.0": "rweather-arduinolibs-61e84b220fc8dfe83c2e04716d0fa88cfaddadf6.zip",
        }[spec]
    return (SOURCES / filename).resolve(strict=True)


def unpack(source, destination):
    with ZipFile(source) as package:
        root, = {path.split("/")[0] for path in package.namelist()}
        if root in ("", ".", ".."):
            raise ValueError(f"Bad source directory in {source}")
        package.extractall(destination)
    return destination / root


def native_libraries(upstream):
    for spec in upstream.get("env:native", "lib_deps"):
        source = archive(spec)
        if spec.startswith("rweather/Crypto@"):
            yield unpack(source, SOURCES) / "libraries/Crypto"
        elif spec.startswith("adafruit/Adafruit seesaw Library@"):
            # SeeSaw and ST7735 declare each other. Place their actual upstream
            # trees in this environment's library storage before resolution.
            local = Path(upstream.get("platformio", "libdeps_dir")) / "native"
            yield SOURCES / "arduino-libraries-SD-1.3.0.zip"
            yield unpack(SOURCES / "adafruit-Adafruit-ST7735-Library-1.12.0.zip", local)
            yield unpack(source, local)
        else:
            yield source


def install_scons():
    # ToolPackageManager copies the signed SCons distribution into the
    # project-local storage and checks it against platformio-core's spec.
    tool = Path("/usr/lib/scons")
    if '__version__ = "4.11.1"' not in (tool / "scons.py").read_text().splitlines():
        raise ValueError("Unexpected scons-local version")
    ToolPackageManager().install(
        PackageSpec(owner="platformio", name="tool-scons", uri=tool.as_uri())
    )
    if not get_core_package_dir("tool-scons", auto_install=False):
        raise ValueError("The supplied SCons package does not satisfy platformio-core")


def main():
    upstream = ProjectConfig()
    platform = archive(upstream.get("env:native", "platform").strip())
    libraries = list(native_libraries(upstream))

    # The platform pins framework-portduino by commit. Its WiFi gitlink is
    # absent from GitHub archives, so it has its own verified source.
    with ZipFile(platform) as package:
        manifest, = [p for p in package.namelist() if p.endswith("/platform.json")]
        configured = json.loads(package.read(manifest))["packages"]["framework-portduino"]
        if configured["version"].partition("#")[2] != FRAMEWORK:
            raise ValueError("Portduino framework revision differs from platform-native")
    framework = unpack(SOURCES / f"meshtastic-framework-portduino-{FRAMEWORK}.zip", SOURCES)
    wifi = unpack(SOURCES / f"meshtastic-WiFi-{WIFI}.zip", SOURCES)
    shutil.copytree(wifi, framework / "libraries/WiFi", dirs_exist_ok=True)

    install_scons()

    # Read all upstream defaults, selectors and build flags. Only override
    # source locations, retaining PlatformIO's normal dependency evaluation.
    Path("native-platformio.ini").write_text(
        "[platformio]\nextra_configs =\n    platformio.ini\n    native-inputs.ini\n"
    )
    Path("native-inputs.ini").write_text(
        "[env:native]\n"
        f"platform = {platform.as_uri()}\n"
        f"platform_packages = framework-portduino@{framework.as_uri()}\n"
        "lib_deps =\n" + "".join(f"    {lib.as_uri()}\n" for lib in libraries)
    )


if __name__ == "__main__":
    main()
