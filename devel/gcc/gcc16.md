# Fedora 45 原生 GCC 源码

主树的 `toolchain/gcc/gcc16.json` 固定 SRPM、签名指纹及 GCC、ISL、卸载后端和数学库的归档身份。
本目录的 [gcc16-series.json](gcc16-series.json) 是 M1 和 M2 共用的执行表。每行的
`offsets` 按 GNU patch 的输出顺序登记非零偏移，每项为文件名、块号及带符号行数。
偏移必须逐项相等，模糊匹配和反向应用一律失败。保留签名包内的原补丁和已有本地补丁原文。
`gcc16.mk` 只在原生 GCC 16 下覆盖准备规则，旧版本继续使用原来的 Makefile。

## Fedora 45 x86_64 的 %prep

对已验签、已复核摘要的文件运行
`rpmspec -P --target x86_64 --define "_sourcedir $PWD" gcc.spec`。
以下顺序来自展开的脚本。构建只执行审核过的准备规则。

| 顺序 | Fedora 的操作 | 本树的处理 |
| --- | --- | --- |
| 1 | 解开 Source0、1、2、3，调整权限 | 验证所有成员。展开 GCC、ISL 并统一权限。NVPTX Tools 和 Newlib 留待卸载阶段 |
| 2 | 依次应用 0、2、3、4、5、6、7、8、9、10、11、12、50，均在源码根用 `-p0` | ISL 启用 5、6、50。当前不生成 libstdc++ 文档，跳过 7。保留各架构分支。Fedora 45 满足 10 的条件 |
| 3 | 以 ISL 的 `ax_prog_cxx_for_build.m4` 时间设置 `ax_prog_cc_for_build.m4` | 保留。RHEL 9 以上才有的 100（`-p1`）不在本次展开中 |
| 4 | 删除 D 的 `forkgc2.d`，写入两份 Red Hat DEV-PHASE，选 native 副本 | 保留测试源码，检查上游空 DEV-PHASE、BASE-VER 和 DATESTAMP。保留 genversion.cc 中的日期，编译器标识由 OpenWrt 配置提供 |
| 5 | `contrib/gcc_update --touch` | 先应用下表的本地公共补丁及 x86 库目录调整，再执行时间对齐。M1、M2 到此比较公共树 |
| 6 | 替换 options.texi 中的不换行空格，开启 report-bug 两个默认开关，删除 Go 的 goroutines.go | 无文档构建或 Fedora 崩溃报告集成，保留上游默认值和测试。ARM、PPC、SPARC 专用条件操作未展开 |
| 7 | 本树 M2 专用 | 解开并链接 GMP、MPFR、MPC。在 GMP 的 acinclude.m4 和 configure 中分别替换 1 和 2 个旧式函数探针，MPFR 的配置禁用 LTO，最后应用交接补丁 |

只注释 `gcc/config/i386/t-linux64` 中三条 MULTILIB_OSDIRNAMES 设置，以沿用纯 64 位
`/usr/lib`。接入 i686 时须重新定义映射。Fedora 0 的 Ada 分支仍根据 `../lib64` 判断字长，
接入 Ada 时要调整。ISL 目录仅展开和打补丁，私有 `libisl.so.23` 的构建、安装和加载另验。

## patches-15.x 逐项复核

各行以文件名前缀标识，移植项直接按执行表引用原文件和 SHA-256，均用 `-p1`。

| 编号 | 结论 | 依据 |
| --- | --- | --- |
| 002 | 不适用 | Apple 文件系统大小写规则 |
| 003 | 不适用 | 当前为同字长 LP64 引导，保留 real_value 宽度断言 |
| 010 | 移植 | 精简根不生成 Info，保留原来的空目标 |
| 230 | 不适用 | musl 的 libssp 选择，目标使用 glibc |
| 300 | 不适用 | MIPS 的 Os 成本模型 |
| 800 | 不适用 | ARMv5TE 双字访存 |
| 810 | 不适用 | ARM 软浮点 libgcc |
| 820 | 移植 | 旧根含 libgcc_pic.a，保留独立 PIC 归档 |
| 830 | 不适用 | AArch64 原子操作 |
| 840 | 不适用 | ARMv4 链接器修正 |
| 850 | 移植 | 保持 Linux 共享 libgcc 和版本脚本行为，架构专用分支不在 x86 生效 |
| 851 | 不适用 | 外部 libunwind，保留 GCC 原有兼容符号 |
| 870 | 不适用 | PowerPC 寄存器保存与恢复 |
| 900 | 不适用 | MIPS16 CRT |
| 910 | 不适用 | 原生适配器取消 GCC_HONOUR_COPTS 并重置 TARGET_CFLAGS，不传 -fhonour-copts。旧补丁在 gcc/common.opt 也不能直接应用 |
| 920 | 不适用 | 原生 specs 不依赖缺失变量的空值回退，保留上游诊断 |
| 960 | 不适用 | 仅用于交叉编译 gotools |
| 970 | 不适用 | macOS ARM64 宿主 |
| 980 | 不适用 | Xcode 的 zlib 头文件 |
| 990 | 移植 | ostream.h 的 _Disable_exceptions 构造和析构仍无 always_inline，保留 Boost.Log 链接修复 |
| 991 | 移植 | lto-streamer-out.cc 仍直接序列化 get_src_pwd()，保留调试路径重映射 |
| host-gcc-handoff.patch | 仅 M2 移植 | Makefile.in 的两块均偏移 +595 行。保留 OPENWRT_BUILD_STAGE1 门控、重入校验和 fixincludes 使用 xgcc 的规则 |
