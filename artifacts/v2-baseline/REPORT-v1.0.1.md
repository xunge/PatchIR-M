# PatchIR-M v1.0.1 算法验证报告

本轮建立验证基线，未修改核心算法、原始 fixtures 或历史断言。新增 33 个独立场景位于 tests/regression，每个包含 before.ll、after.ll、expected.patchir、test_metadata.json，并保留 actual.patchir。expected 为预先编写的精简输出契约，未从程序输出生成。未自动提交 Git；当前目录没有可用的 Git 仓库元数据。

## 运行方式

```sh
ctest --test-dir build --output-on-failure
python3 tests/run_regression.py --timeout 120
```

脚本依赖 LLVM 18 opt、Python 3、GNU time 和已构建 CLI。每次先对两个输入执行 `opt-18 -passes=verify`，再调用真实 CLI；有失败即返回非零。只忽略编辑标记后的缩进及末尾换行，保持内容、顺序、块关系及编辑数量。使用 --no-inline 隔离匹配与表达式内联；默认内联路径仍仅由原有集成测试覆盖，不能据此宣称全面验证。

## 实际实现

src/PatchIR.cpp 的 matchBlocks 对所有块对提取 opcode 直方图、终结符、大小、PHI 数、前驱/后继数和名称提示，排序后以阈值 7 贪心一对一匹配。它没有 CFG 同构约束，也没有拆分合并模型。

alignInstructions 在每个匹配块内进行二维动态规划，gap=7，同 opcode 才允许配对；相似度使用类型、操作数个数、原始打印文本、比较谓词、调用目标及操作数类型。不使用定义使用图验证身份。空间和时间均随块内指令对数量增长。

SSA 映射由指令配对导出：After 结果采用 Before 名称，函数参数按位置配对。序列化先打印 LLVM 指令，再进行 token 替换；普通 BB 操作数变为 bb 编号，PHI incoming block 不在普通 Value operand 遍历中，因而漏替换。PHI incoming 顺序也直接参与文本比较。修改输出为相邻 -/+ 行，非单独 +/- 记录。默认单使用者安全表达式可能内联。

## 结果与能力边界

原有 CTest 1/1 通过；新增 33 场景 15 PASS、18 FAIL，无非法输入。每个场景状态见 test_summary.csv。FAIL 不等于未检出变化，例如 A6 检出了 opcode 替换，但先新增后删除，不符合本测试的删除优先契约。严格输出失败和语义漏报应区别解读。

已通过的样例覆盖完全相同、整数常量变化、单条增删、普通操作数变化、参数类型签名变化、当前具名块的文本重排、SSA 名称变化、定义使用变化、重复 opcode 的常量变化，以及条件、目标交换、边增删、Switch、循环回边。通过只证明这些具体样例，不能推广到任意 CFG。

尚未满足：PHI 块名称规范化、PHI 顺序不变性、跨块身份保留、精简拆分合并、稳定块增删输出。B1 使用重命名的符号标签，尚需补充 LLVM 数字槽位标签测试；C1 使用命名 SSA，尚需数字槽位测试。参数增加测试尚未覆盖删除、类型变更及属性。跨块测试的空预期表达语义不变时抑制移动的目标，当前不具备这一能力。

## 三个最严重问题

1. PHI Incoming Block 未规范化，纯块改名产生伪差分，并违反统一 bb 输出。最小复现 B1、C4、C5；建议首先使用 PHINode API 渲染并按匹配前驱比较 value/block 对。
2. 无跨块匹配，指令移动、拆分合并产生冗余增删。最小复现 B7、E1；建议块内匹配后对未匹配指令做函数范围候选匹配，以操作数身份验证，再抑制纯移动输出。
3. 相同 opcode 候选缺乏数据流约束，块匹配也无 CFG 一致性约束；现有通过样本不足以证明可靠性。建议增加对称块、重复 opcode 交换及 SSA 名称置换对抗样例，并输出可选配对诊断以测量误配漏配。此项为源码确认的风险，非本轮已量化误配结论。

此外二维 DP 在大单块上有明显性能风险；performance.csv 给出受超时限制的实测，超时不能作为通过。

## 指标解释

CSV 统计物理输出行、+/- 行、核心 modified 和 matched 计数、matched-modified 的未变化配对数。修改在文本中计入新增和删除，不能将这两项再与修改数相加。Token 为正则词法近似，不是模型 tokenizer。false_diff_lines 只对空预期样本计算。核心不暴露具体配对身份，因此 wrong_matches 和 missed_matches 如实记为 NA，不以零代替；这部分评价要求尚未完成。

## 插件

build/libPatchIRPass.so 存在；实际加载命令、返回值与输出在 tests/plugin_validation.txt。源码只注册 patchir-snapshot，读取一个 Module 并统计函数、块、指令；没有 Before/After 双输入，没有调用 generatePatchIR。CLI 与插件差分一致性目前不可测，不能声称已经实现。

## 下一版

先修复 PHI 渲染并以已留存失败样例回归；再增加可选配对诊断以建立身份真值评估；随后实现保守的函数级未匹配指令匹配。性能上先缓存类型/指令文本和相似度特征，再考虑线性空间对齐，保留确定性。插件应另行定义双 Module 输入接口并复用核心，不应把 snapshot 成功当成差分成功。

实测补充：插件加载返回 -6，LLVM 命令行选项重复注册而 abort，尚未成功加载，疑似插件静态链接 LLVM 与 opt 进程重复注册，需检查链接策略。10/100/1000 条分别耗时 0.006601/0.038595/2.635880 秒，RSS 5120/5632/10752 KB；10000 条在 60 秒超时，RSS、匹配数及完整输出大小不可得。尚未验证不同块规模分布及多次性能采样。
