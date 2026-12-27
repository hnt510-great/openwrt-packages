"""Partition GCC's DESTDIR before OpenWrt creates the individual APKs."""

import json
from pathlib import Path
import shutil
import sys


RUNTIMES = {
    'libgcc': 'libgcc_s.so.1',
    'libstdcpp': 'libstdc++.so.6',
    'libatomic': 'libatomic.so.1',
    'libquadmath': 'libquadmath.so.0',
    'libgomp': 'libgomp.so.1',
}


def files(directory):
    return {p.relative_to(directory).as_posix() for p in directory.rglob('*')
            if p.is_symlink() or p.is_file()}


def split(source, output, target, version, *, full=False, bootstrap=False):
    if full:
        import full as extras
        if version != '16':
            raise ValueError('Full toolchain requires GCC 16')
    private = f'usr/lib/gcc/{target}/{version}'
    i686 = 'gcc-stage3-i686'
    inputs = files(source)
    assigned = {}
    owners = {}
    links = {}
    pruned = {}

    def assign(name, package='gcc', dest=None, link=None):
        if name in assigned:
            raise ValueError(f'Duplicate GCC input: {name}')
        if name not in inputs:
            raise ValueError(f'Missing GCC input: {name}')
        dest = dest or name
        if dest in owners:
            raise ValueError(f'Duplicate GCC output: {dest}')
        assigned[name] = dest
        owners[dest] = package
        path = source / name
        if path.is_symlink():
            target_name = path.readlink()
            if str(target_name) != target_name.name or not path.is_file():
                raise ValueError(f'Invalid GCC link: {name} -> {target_name}')
        if link:
            links[dest] = link

    for name in ('gcc', 'g++', 'c++', 'gcc-ar', 'gcc-nm', 'gcc-ranlib'):
        assign(f'usr/bin/{name}')
        assign(f'usr/bin/{target}-{name}')
    assign(f'usr/bin/{target}-gcc-{version}')
    for name in ('cpp', 'gcov', 'gcov-dump', 'gcov-tool', 'lto-dump'):
        assign(f'usr/bin/{name}')

    for name in (
        'cc1', 'cc1plus', 'collect2', 'g++-mapper-server', 'lto1', 'lto-wrapper',
        'liblto_plugin.la', 'liblto_plugin.so', 'libgcc.a', 'libgcc.map',
        'libgcc_eh.a', 'libgcc_pic.a', 'libgcov.a', 'crtbegin.o', 'crtbeginS.o',
        'crtbeginT.o', 'crtend.o', 'crtendS.o', 'crtfastmath.o', 'crtprec32.o',
        'crtprec64.o', 'crtprec80.o', 'plugin/gengtype', 'plugin/gtype.state',
    ):
        assign(f'{private}/{name}')
    for directory in ('include', 'include-fixed', 'install-tools', 'plugin/include'):
        for name in files(source / private / directory):
            owner = 'gcc'
            if bootstrap and directory == 'include' and name.split('/')[0] in (
                    'objc', 'd', 'ISO_Fortran_binding.h', 'sanitizer'):
                continue
            if full and directory == 'include':
                owner = extras.HEADERS.get(name.split('/')[0], owner)
            assign(f'{private}/{directory}/{name}', owner)
    for name in files(source / 'usr/include/c++' / version):
        owner = 'gcc'
        if (full or bootstrap) and name.startswith(f'{target}/32/'):
            owner = i686 if bootstrap else 'gcc-multilib'
        assign(f'usr/include/c++/{version}/{name}', owner)
    for plugin in ('libcc1plugin', 'libcp1plugin'):
        for suffix in ('.la', '.so', '.so.0', '.so.0.0.0'):
            assign(f'{private}/plugin/{plugin}{suffix}')

    for package, soname in RUNTIMES.items():
        runtime = f'usr/lib/{soname}'
        assign(runtime, package)
        if (source / runtime).is_symlink():
            real = (source / runtime).readlink()
            if real.name != str(real) or not real.name.startswith(soname + '.'):
                raise ValueError(f'Invalid GCC SONAME link: {runtime} -> {real}')
            assign(f'usr/lib/{real}', package)
        dev = soname.rsplit('.', 1)[0]
        assign(f'usr/lib/{dev}', dest=f'{private}/{dev}',
               link=None if package == 'libgcc' else f'../../../{soname}')
    archives = ['libstdc++.a', 'libsupc++.a', 'libstdc++exp.a', 'libstdc++fs.a',
                'libgomp.a', 'libatomic.a', 'libquadmath.a', 'libgomp.spec']
    if version == '16':
        archives.extend(('libatomic_asneeded.so', 'libatomic_asneeded.a', 'libgcc_s_asneeded.so'))
    for name in archives:
        assign(f'usr/lib/{name}', dest=f'{private}/{name}')

    for header in ('include/stddef.h', 'plugin/include/gcc-plugin.h', 'plugin/include/gmp.h'):
        if f'{private}/{header}' not in assigned:
            raise ValueError(f'Missing GCC header: {header}')
    if f'usr/include/c++/{version}/iostream' not in assigned:
        raise ValueError('Missing C++ headers')

    if bootstrap:
        for item in ('crtoffloadbegin.o', 'crtoffloadend.o', 'crtoffloadtable.o',
                     'crtoffloadtableS.o', 'libisl.so.23'):
            assign(f'{private}/{item}')
        for item in ('crtbegin.o', 'crtbeginS.o', 'crtbeginT.o', 'crtend.o', 'crtendS.o',
                     'libgcc.a', 'libgcc_eh.a', 'libgcc_pic.a'):
            assign(f'{private}/32/{item}', i686)
        # g++ injects -latomic_asneeded even for glibc's empty link test.
        for item in ('libgcc_s.so', 'libgcc_s.so.1', 'libstdc++.so', 'libstdc++.so.6',
                     'libstdc++.a', 'libsupc++.a', 'libatomic.a', 'libatomic_asneeded.so',
                     'libatomic_asneeded.a'):
            assign(f'usr/lib32/{item}', i686)
        assign(f"usr/lib32/{(source / 'usr/lib32/libstdc++.so.6').readlink()}", i686)
    if full:
        extras.partition(source, inputs, assigned, assign, pruned, private, target)
    for name in inputs - assigned.keys() - pruned.keys():
        if name.startswith(('usr/share/man/', 'usr/share/gcc-')) or name.endswith('-gdb.py'):
            pruned[name] = 'documentation or debugger support'
        elif name.startswith(('usr/lib/libitm.', 'usr/lib/libcc1.')):
            pruned[name] = 'runtime outside core selection'
        elif name == 'usr/lib/libstdc++.modules.json' or (
                Path(name).parent == Path('usr/lib') and name.endswith('.la')):
            pruned[name] = 'unused development metadata'
    unknown = sorted(inputs - assigned.keys() - pruned.keys())
    if unknown and not bootstrap:
        raise ValueError(f'Unassigned GCC inputs: {unknown}')

    for dest, link in (('usr/bin/cc', 'gcc'),
                       ('usr/lib/bfd-plugins/liblto_plugin.so', f'../gcc/{target}/{version}/liblto_plugin.so')):
        if dest in owners:
            raise ValueError(f'Duplicate GCC output: {dest}')
        links[dest] = link
        owners[dest] = 'gcc'

    for name, dest in assigned.items():
        if dest in links:
            continue
        path = output / owners[dest] / dest
        path.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(source / name, path, follow_symlinks=False)
    for dest, link in links.items():
        path = output / owners[dest] / dest
        path.parent.mkdir(parents=True, exist_ok=True)
        path.symlink_to(link)
    script = output / 'gcc' / private / 'libgcc_s.so'
    if script.is_symlink():
        raise ValueError('Expected libgcc_s.so linker script')
    script.write_bytes(script.read_bytes().replace(b'/usr/lib/', b'').replace(b'/lib/', b''))
    if full:
        script32 = output / 'gcc-multilib' / private / '32/libgcc_s.so'
        if script32.is_symlink():
            raise ValueError('Expected i686 libgcc_s.so linker script')
        script32.write_bytes(script32.read_bytes().replace(b'/usr/lib32/', b'').replace(b'/lib32/', b''))
        import posixpath
        for dest, link in links.items():
            if posixpath.normpath(posixpath.join(posixpath.dirname(dest), link)) not in owners:
                raise ValueError(f'Unresolved GCC link: {dest} -> {link}')
    for package in set(owners.values()):
        expected = {name for name, owner in owners.items() if owner == package}
        if files(output / package) != expected:
            raise ValueError(f'Incomplete GCC package: {package}')
    report = dict(assigned=assigned, owners=owners, pruned=pruned, links=links)
    if bootstrap:
        report['deferred'] = unknown
    (output / 'manifest.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n')


if __name__ == '__main__':
    split(Path(sys.argv[1]), Path(sys.argv[2]), sys.argv[3], sys.argv[4],
          full=sys.argv[5:] == ['--full'], bootstrap=sys.argv[5:] == ['--bootstrap'])
