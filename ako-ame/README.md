# AKO4ALL 的 TileLang-RISCV / AME v0.6 适配

这个本地工具让 Agent 围绕一个算子反复做三件事。先查看参考代码和 Ztt 资料，修改工作区里的候选 MLIR，再把这份候选编译成 RISC-V 程序，在 gem5 测完整算子。它沿用了 AKO4ALL 的工作区、知识目录、逐轮实验和保留最佳候选的做法。源码来源见 [AKO4ALL](https://github.com/TongmingLAIC/AKO4ALL/tree/bbd0e1cf1ce2fb19d4322a932680f4c3d175d80e)。

## 开始一个转置实验

需要 Python 3.9 或更高版本，以及下表列出的本机工具。将工具包固定在一个目录，再初始化个人工作区。

    python3 ame.py doctor
    python3 ame.py list
    python3 ame.py init transpose ~/ame-runs/transpose-01
在你平时用的代码 Agent 中打开新建的 `~/ame-runs/transpose-01` 目录，给它一句任务即可。

> 请按 SKILL.md 优化这个转置算子。先测原始实现，再尝试按块转置写回。用相同输入检查输出，告诉我哪一版完整调用的 gem5 周期最少，并给出这份源码的位置。

Agent 直接读工作区里的文件。AGENTS.md 指向实验步骤，source/baseline.mlir 保存初始实现，knowledge/ 里有 Ztt 指令页码、LLVM 编码表和后端说明。Agent 编辑的是 solution/kernel.mlir，每做一轮修改就运行 `bash scripts/bench.sh "本轮想验证的改法"` 做本地评测。随包的 controls/ 保存已知实现，供复现实验时使用。

在工具包目录运行下面的命令，可以查到通过数值检查且周期最少的源码快照。

    python3 ame.py best ~/ame-runs/transpose-01

每轮目录位于 trajectory/。full.mlir 是送进编译器的完整快照，host.mlir 是分离矩阵操作后的普通 MLIR，tiles.s 是从候选生成的矩阵汇编。普通 MLIR 继续生成 kernel.ll 和 kernel.o，最后链接成 kernel.elf。result.json 保存运行配置、源码和 ELF 指纹、数值校验和完整调用周期。比较候选前先通过输出、保护区及输入检查。每一轮执行同一批输入两遍，分别保留原始记录。多输入算例按完整调用周期之和排名。best 只在同一套测试数据、模拟配置和基线二进制下比较。

## 换算子时谁做什么

内置算例为 transpose、prefix、gate、gate_backward、weight、add、sub、mul、neg、gemm、rms_norm。prefix 测按行前缀和，gate 和 gate_backward 分别测试前向和反向。加减乘、取负、GEMM、RMSNorm 来自 TileLang-RISCV 实际生成的结构化 MLIR，带三组输入和独立参考输出。转置和前缀和使用一组确定性输入，转置核对完整输出的每个位。Engram 使用固定测试输入。各算例的参考输出类型和容差见对应的 fixture.json。

接入新算子时，可以复制一个最接近的 fixtures 子目录。提供 baseline.mlir、fixture.json、driver.c（或目标平台 driver.o）、测试输入和每个输出对应的 .torch 原始字节。单组参考输出放算例目录，多组按 seeds 的值建子目录。驱动为每个输入输出 3 个小端 uint64，依次为完整调用周期、AME 状态、保护区检查结果，后面紧跟该输入的各输出张量。若有独立分块 C 对照，提供相同函数接口的 reference.c 即可。外部目录和共享算例目录都能接入。

    python3 ame.py init /path/to/new-case ~/ame-runs/new-01
    AME_CASES_DIR=/path/to/group-cases python3 ame.py list

换算子需要提供该算子的计算定义、接口、测试数据和独立正确答案。编译、知识检索、候选修改、gem5、计时、保留最佳版本都可以共用。case.json 标明修改的后端，knowledge/backend.md 解释本地 ame.* 实验写法、历史 Engram 的 bosc_ame 写法，以及通过 native 接入指定版本的 Buddy/LLVM。要测组里的正式 Buddy pass，可设置 AME_NATIVE_OPT、AME_NATIVE_TRANSLATE 和相应 MLIR/LLVM 路径，并在可信算例里指定 pipeline。包内的手写 AME 性能数据走本地编码通路。

## 查覆盖范围

    python3 validate.py --out ~/ame-runs/recheck-01
    python3 check_encodings.py
    python3 check_lowering.py
    python3 scan_corpus.py --scan /path/to/scan.json --corpus /path/to/backend-with-gates --out coverage.json

validate.py 从算例源码重跑正确候选和故意改错的候选。两个 check 命令分别核对上游 138 项编码和生成 RV64 目标文件。scan_corpus.py 使用算子到程序的既有映射，从 structured.mlir 重新编译；输出保留每个程序的状态、指纹和算子关联。全量生成目标文件与逐项运行数值测试分别记录。validation/ 中附这次运行的数据。

## 评测机配置

| 环境变量 | 指向 |
| --- | --- |
| AME_GEM5 | 本机可执行的 gem5.fast |
| AME_GEM5_CONFIG | 与该模拟器配套的 example/ame_config.py，保留相邻的配置文件 |
| AME_LLVM_BIN | 含 llc 和 llvm-mc 的目录 |
| AME_MLIR_BIN | 含 mlir-opt 和 mlir-translate 的目录 |
| AME_MLIR_LIB | MLIR 工具需要的动态库目录（系统已配置时可省略） |
| AME_CLANG | clang 可执行路径（默认优先使用 AME_MLIR_BIN 同目录的 clang） |
| AME_LLD_LIB | ld.lld 所需的额外动态库目录（可省略） |
| AME_LLD | ld.lld 程序（也可在 PATH 中查找） |
| AME_PICOLIBC_LIB | RISC-V 目标的 libc.a 和 libm.a 所在目录 |
| AME_LINK_SCRIPT | 裸机链接脚本，默认取模拟器 example/common/link.ld |

建议将 AME_MLIR_BIN 和 AME_LLVM_BIN 指向同一版本的 LLVM/MLIR。Mac 复跑使用 LLVM 23 的 MLIR、LLVM IR 生成和汇编工具。实验用 AME_gem5 版本 ca5dfffe0db6327e345c12aa49a080373ff419ee。固定设备配置为 Minor CPU、矩阵操作延迟 16、向量操作延迟 6。doctor 检查路径，真正能否运行以首次 bench 为准。复用原实验目录时也支持设置 AME_LAB_ROOT，自动定位原目录中的工具。

