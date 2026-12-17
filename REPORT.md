# PatchIR-M v2 实现与验证报告

本轮重构已落地，保持 bbN、LLVM-like +/- 输出。原始 LLVM IR、旧 expected.patchir 和旧断言未修改；未提交 Git。旧 v1.0.1 报告保存在 artifacts/v2-baseline/REPORT-v1.0.1.md。

## 实现内容

- src/Matching.cpp：类型约束、参数使用关系及 spill-slot 锚点、入口/内容锚点、CFG/循环/支配证据、全局块分配、函数级 def-use 指令匹配、跨块成员关系与保守回退。
- src/Serialization.cpp：克隆 Module、Value 层命名、冲突消解、PHI pair 排序、共享 ModuleSlotTracker、Metadata/Attribute 内容展开、相关全局引用闭包及私有常量内容匹配。
- src/PatchIR.cpp：身份建立后生成差分，引用类型布局及被调用函数声明依赖，参数顺序变化与内存操作顺序变化保留，输出独立配对 JSON。规范化函数再次通过 LLVM Verifier。
- src/Representation.cpp：可选后置内联，默认关闭，完整保留 LLVM 打印的 flags 和操作数。
- plugin/PatchIRPassPlugin.cpp：共享 LLVM 链接，新增显式 Before 路径的双 Module Pass；原 snapshot 保留。

## 验证结果

CTest：4/4 通过（原集成、插件 CLI 一致性、人工身份真值、新正确性集）。正确性集包含 22 个检查，覆盖 SSA 名称置换、数字槽位、PHI、全局依赖、属性/循环 Metadata、引用布局、效果顺序、参数重排、可选内联、长数据流链及诊断确定性。

旧严格文本测试：28/33 PASS。未改变预期、未跳过失败；该脚本仍以非零退出。初始 v1.0.1 为 15/33。

| 场景 | 状态 | 说明 |
|---|---|---|
| A1_no_change | PASS |  |
| A2_constant | PASS |  |
| A3_instruction_add | PASS |  |
| A4_instruction_delete | PASS |  |
| A5_operand | PASS |  |
| A6_opcode | PASS |  |
| A7_parameter | PASS |  |
| B1_block_renumber | PASS |  |
| B2_block_reorder | PASS |  |
| B3_block_add | FAIL | 与 B5 输入相同，但预期要求删除再新增 ret；v2 保留 ret 身份。 |
| B4_block_delete | FAIL | 与 B6 输入相同，但预期要求删除再新增 ret；v2 保留 ret 身份。 |
| B5_block_split | PASS |  |
| B6_block_merge | PASS |  |
| B7_block_membership | PASS |  |
| C1_ssa_renumber | PASS |  |
| C2_def_use | PASS |  |
| C3_same_opcode | PASS |  |
| C4_phi_value | PASS |  |
| C5_phi_block | FAIL | 实际已表达 value/predecessor 变化；按 bb 排序输出与原预期 pair 顺序不同。 |
| C6_phi_order | PASS |  |
| C7_phi_add | FAIL | 实际新增前驱及 incoming 正确；旧 expected 在同一函数中重复 FUNC 头。 |
| C8_phi_delete | FAIL | 实际删除前驱及 incoming；区段顺序和 PHI pair 排序不同。 |
| D1_condition | PASS |  |
| D2_swap_targets | PASS |  |
| D3_edge_add | PASS |  |
| D4_edge_delete | PASS |  |
| D5_switch | PASS |  |
| D6_backedge | PASS |  |
| D7_join_path | PASS |  |
| E1_single_move | PASS |  |
| E2_sequence_move | PASS |  |
| E3_move_preserve_use | PASS |  |
| E4_move_change_user | PASS |  |

5 项文本失败的差异均保存在各 fixture 的 actual.patchir。B3/B5 和 B4/B6 分别具有完全相同输入但要求不同输出，无法同时满足；原预期仍原样保留。PHI incoming 的新增/删除及 pair 规范化另外由 test_phi_incoming_add_delete、test_phi 等不依赖这些旧格式契约的测试验证。

## 身份准确率

人工完整真值覆盖 15 个合成场景，正确配对 39 条，误配 0 条，漏配 0 条。见 artifacts/matching_accuracy.csv 与 tests/matching_truth.json。其他场景 wrong_matches/missed_matches 仍为 NA，未将算法配对数当成准确率。

## 真实前 20 例

20/20 例成功解析、验证并生成。冻结 32 个唯一 Module，manifest 保存 SHA-256 和编译信息。输出见 [源码/PatchIR 对照](artifacts/v2-real/examples.md)，每例含 pairs.json 和 statistics.txt。OK 表示工具完成且配对满足类型约束，不代表真实语义匹配精度已由人工验收。

| 序号 | 函数 | 输出行 | +/- 行 | 状态 |
|---|---|---|---|
| 1 | show_usage | 3 | 1/1 | OK |
| 2 | xclose | 46 | 19/16 | OK |
| 3 | xclose | 50 | 19/14 | OK |
| 4 | xclose | 50 | 19/14 | OK |
| 5 | xclose | 50 | 19/14 | OK |
| 6 | xread | 20 | 10/1 | OK |
| 7 | xread | 64 | 20/15 | OK |
| 8 | xread | 28 | 10/4 | OK |
| 9 | xread | 28 | 10/4 | OK |
| 10 | xopen_for_read | 33 | 13/4 | OK |
| 11 | xopen_for_read | 23 | 4/3 | OK |
| 12 | xopen_for_read | 23 | 4/3 | OK |
| 13 | xopen_for_read | 23 | 4/3 | OK |
| 14 | xopen_for_write | 12 | 2/1 | OK |
| 15 | xopen_for_write | 12 | 2/1 | OK |
| 16 | xopen_for_write | 12 | 2/1 | OK |
| 17 | xopen_for_write | 12 | 2/1 | OK |
| 18 | build_decode_table | 17 | 4/4 | OK |
| 19 | build_decode_table | 42 | 10/11 | OK |
| 20 | build_decode_table | 47 | 12/12 | OK |

show_usage 现在只输出相关字符串内容差异，不混入无关 !dbg 变化。build_decode_table 的配对和控制流变化保留在诊断中，纯计算移动不再逐条重发；内存/调用跨块移动仍保守保留 +/-。没有对特定函数名称编写算法规则。

## 性能

每种规模测试相同输入和单常量修改，各 3 次。记录单进程 GNU time 峰值 RSS，墙钟包括进程启动；不含预先 Verifier 的时间。

| 指令数 | 负载 | 中位秒 | 最大 RSS KB | 匹配数 | 输出字节 |
|---|---|---|---|---|---|
| 10 | identical | 0.022427 | 37888 | 10 | 0 |
| 10 | constant-edit | 0.023619 | 37888 | 10 | 68 |
| 100 | identical | 0.025998 | 37888 | 100 | 0 |
| 100 | constant-edit | 0.030856 | 37888 | 100 | 68 |
| 1000 | identical | 0.117346 | 39424 | 1000 | 0 |
| 1000 | constant-edit | 0.066351 | 39424 | 1000 | 68 |
| 10000 | identical | 0.694524 | 53140 | 10000 | 0 |
| 10000 | constant-edit | 0.435093 | 53048 | 10000 | 68 |

扩展单常量性能测试曾暴露大候选桶跳过导致长链漏配，已保存失败复现并加入 2000 指令回归；当前 10000 指令单常量修改仅输出对应指令 -/+。结果不能推广为大量基本块或复杂 Metadata 图的最坏情况保证。

## 插件

libPatchIRPass.so 已生成；opt-18 18.1.3 加载 snapshot 成功，双 Module diff 与 CLI 字节一致。使用共享 LLVM 消除了原先的重复命令行选项注册崩溃。运行语法见 docs/V2_RUN.md，集成验证在 tests/test_plugin.py。

## 最重要的三个剩余风险

1. 复杂或对称 CFG、重复 opcode 和未知数据流候选仍依赖启发式证据；真实 20 例缺少人工逐条配对真值，不能声称无误配。
2. 拆分合并通过跨块指令身份与成员关系表达，不是完整的区域等价证明；内存 alias 分析、函数重命名和通用跨过程源修改归因未实现。
3. 大量基本块的稠密全局分配是立方复杂度；高度共享 Metadata 的内容展开可能膨胀。单块 10000 指令性能通过不能消除这两类风险。

## 后续建议与使用限制

先对困难真实样例的 pairs.json 建立人工真值，再决定候选阈值与回退策略；增加对称循环、同类型参数插入和 memory effects 的对抗集。下一步性能工作针对稀疏 CFG 候选分配和有共享定义的 Metadata 规范化。训练前应设置匹配精度门槛，并单独核验编译器优化引起的真实 IR 变化；本轮没有证明 IR 编辑等同于源代码编辑。

tokens 列明确标记 lexical-regex-v1，为词法计数，不是模型 tokenizer。score/confidence 是匹配证据分层而非校准概率。instructions_modified 为指令对数量，文本修改同时占一条删除和一条新增，不能重复相加。

完整算法、边界和执行命令见 docs/V2_DESIGN.md、docs/V2_RUN.md。本轮源码补丁：artifacts/PatchIR-M-v2.patch。
