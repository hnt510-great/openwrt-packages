"""Additional GCC 16 install rules. Unknown compiler outputs remain fatal."""

from pathlib import Path
import re

FRONTENDS = {
    'gcc-gfortran': ('f951', 'gfortran', 'f95'),
    'gcc-objc': ('cc1obj',),
    'gcc-objcxx': ('cc1objplus',),
    'gcc-go': ('go1', 'gccgo', 'go', 'gofmt'),
    'gcc-gm2': ('cc1gm2', 'gm2', 'gm2l', 'gm2lgen', 'gm2lcc'),
    'gcc-algol68': ('a681', 'ga68'),
    'gcc-gnat': ('gnat1', 'gnat', 'gnatbind', 'gnatchop', 'gnatclean', 'gnatgcc', 'gnatkr',
                 'gnatlink', 'gnatls', 'gnatmake', 'gnatname', 'gnatprep'),
    'gcc-gdc': ('d21', 'gdc'),
    'gcc-cobol-frontend': ('cobol1', 'gcobol', 'gcobc'),
}
# Library stem -> SONAME major, runtime package, development owner.
LIBS = {
    'itm': (1, 'libitm1', 'gcc-libitm'),
    'gfortran': (5, 'libgfortran5', 'gcc-gfortran'),
    'objc': (4, 'libobjc4', 'gcc-objc'),
    'go': (25, 'libgo25', 'gcc-go'),
    'ga68': (2, 'libga68-2', 'gcc-algol68'),
    'gphobos': (7, 'libgphobos7', 'gcc-gdc'),
    'gdruntime': (7, 'libgdruntime7', 'gcc-gdc'),
    **{n: (v, f'lib{n}{v}', 'gcc-sanitizers')
       for n, v in [('asan', 8), ('hwasan', 0), ('ubsan', 1), ('lsan', 0), ('tsan', 2)]},
    **{f'm2{n}': (21, f'libm2{n}21', 'gcc-gm2') for n in ('cor', 'iso', 'log', 'min', 'pim')},
}
CORE32 = {
    'gcc_s': (1, 'lib32-gcc1'), 'stdc++': (6, 'lib32-stdcpp6'),
    'gomp': (1, 'lib32-gomp1'), 'quadmath': (0, 'lib32-quadmath1'), 'atomic': (1, 'lib32-atomic1'),
}
HEADERS = {'objc': 'gcc-objc', 'd': 'gcc-gdc', 'ISO_Fortran_binding.h': 'gcc-gfortran',
           'sanitizer': 'gcc-sanitizers'}
DIRECTORIES = {'adalib': 'gcc-gnat', 'adainclude': 'gcc-gnat', 'ada_target_properties': 'gcc-gnat',
               **{tool: 'gcc-go' for tool in ('cgo', 'vet', 'buildid', 'test2json')},
               **{name: 'gcc-gfortran' for name in ('libcaf_single.a', 'libcaf_shmem.a')},
               **{f'lib{lib}_preinit.o': 'gcc-sanitizers' for lib in ('asan', 'tsan', 'lsan')},
               'cobol': 'gcc-cobol-frontend', 'm2': 'gcc-gm2', 'plugin/m2rte.so': 'gcc-gm2',
               'finclude': 'gcc-gfortran', 'ga68.m68': 'gcc-algol68', 'libisl.so.23': 'gcc'}


def partition(source, inputs, assigned, assign, pruned, private, target):
    for name in ('crtoffloadbegin.o', 'crtoffloadend.o', 'crtoffloadtable.o', 'crtoffloadtableS.o'):
        assign(f'{private}/{name}')
    for package, (binary, *tools) in FRONTENDS.items():
        assign(f'{private}/{binary}', package)
        for tool in tools:
            for filename in (tool, target + '-' + tool):
                path = f'usr/bin/{filename}'
                if path in inputs:
                    # Keep the system Go toolchain's public entry points.
                    dest = path + '.gcc' if filename in ('go', 'gofmt') else path
                    assign(path, package, dest=dest)
    assign(f'{private}/libisl.so.23')
    for abi, libdir, devdir in ((64, 'usr/lib', private), (32, 'usr/lib32', private + '/32')):
        m32 = abi == 32
        libraries = dict(LIBS)
        if m32:
            libraries.update({k: (v, pkg, 'gcc-multilib') for k, (v, pkg) in CORE32.items()})
        else:
            libraries.update({'gomp-plugin-nvptx': (1, 'gcc-plugin-nvptx', 'gcc-plugin-nvptx'),
                              'gomp-plugin-gcn': (1, 'gcc-plugin-amdgcn', 'gcc-plugin-amdgcn')})
        for stem, (major, package, dev) in libraries.items():
            base = f'lib{stem}'
            soname = f'{base}.so.{major}'
            path = f'{libdir}/{soname}'
            if m32 and stem not in CORE32:
                package = 'lib32-gcc-extra'
            if m32:
                dev = 'gcc-multilib'
            if path in inputs or not m32 or stem in CORE32:
                assign(path, package)
                if (source / path).is_symlink():
                    real = (source / path).readlink()
                    if not re.fullmatch(re.escape(soname) + r'(?:\.[0-9]+)+', str(real)):
                        raise ValueError(f'Wrong runtime version: {path} -> {real}')
                    assign(f'{libdir}/{real}', package)
            for suffix in ('.a', '.spec', '.so'):
                path = f'{libdir}/{base}{suffix}'
                if path not in inputs:
                    continue
                link = None
                if suffix == '.so' and stem != 'gcc_s':
                    link = ('../../../../../lib32/' if m32 else '../../../') + soname
                assign(path, dev, dest=f'{devdir}/{base}{suffix}', link=link)
        for stem in ('gnat', 'gnarl'):
            soname = f'lib{stem}-16.so'
            runtime = f'{devdir}/adalib/{soname}'
            if not m32 or runtime in inputs:
                assign(runtime, 'lib32-gcc-extra' if m32 else f'lib{stem}16', dest=f'{libdir}/{soname}')
                name = f'{devdir}/adalib/lib{stem}.so'
                if name in inputs:
                    assign(name, 'gcc-multilib' if m32 else 'gcc-gnat',
                           link=('../../../../../../lib32/' if m32 else '../../../../') + soname)
        for name in sorted(inputs - assigned.keys()):
            if name.startswith(devdir + '/'):
                sub = name[len(devdir)+1:]
                if sub in ('libcaf_single.la', 'libcaf_shmem.la'):
                    pruned[name] = 'unused libtool metadata'
                    continue
                if m32 and (sub.startswith(('crt', 'libgcc', 'libgcov', 'include/'))
                            or sub.endswith(('.a', '.spec'))):
                    assign(name, 'gcc-multilib')
                    continue
                for prefix, owner in DIRECTORIES.items():
                    if sub == prefix or sub.startswith(prefix + '/'):
                        assign(name, 'gcc-multilib' if m32 else owner)
                        break
            elif name.startswith(libdir + '/go/'):
                assign(name, 'gcc-multilib' if m32 else 'gcc-go')
            elif Path(name).parent == Path(libdir):
                basename = Path(name).name
                if basename.endswith(('.la', '.modules.json')):
                    pruned[name] = 'unused development metadata'
                elif basename.startswith(('libcaf_', 'libgobegin.', 'libgolibbegin.', 'libasan_preinit.', 'libhwasan_preinit.',
                                          'libtsan_preinit.', 'liblsan_preinit.', 'libsanitizer.')):
                    dev = ('gcc-gfortran' if basename.startswith('libcaf_') else
                           'gcc-go' if basename.startswith('libgo') else 'gcc-sanitizers')
                    assign(name, 'gcc-multilib' if m32 else dev, dest=f'{devdir}/{basename}')
                elif m32 and basename in ('libsupc++.a', 'libstdc++exp.a', 'libstdc++fs.a', 'libgomp.spec',
                                          'libatomic_asneeded.so', 'libatomic_asneeded.a', 'libgcc_s_asneeded.so'):
                    assign(name, 'gcc-multilib', dest=f'{devdir}/{basename}')
    for name in inputs - assigned.keys():
        if name.startswith(('usr/share/info/', 'usr/share/doc/')):
            pruned[name] = 'documentation'
