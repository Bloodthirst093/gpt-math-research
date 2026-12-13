# 可复跑的 Lean 源码 / Reproducible Lean source

这些文件是独立可核验的小引理。它们不包含任何尚未验收的冻结题证明，也不证明论文中的渐近估计。 / Standalone checked lemmas only, not contest submissions or proofs of the cited asymptotic estimates.

| 源码 / Source | 数学内容 / What is proved | 条数 / Lemmas |
| --- | --- | ---: |
| [Study.lean](../Lean/Study.lean) | 整数和差、公共平移、整除条件差分 / Integer sum–difference identities, translation and divisibility | 3 |
| [Determinant.lean](../Lean/Determinant.lean) | 两个线性式经行列式恢复坐标；消去公共偏移 / Recovering coordinates by a determinant and removing a common offset | 3 |
| [ShortProducts.lean](../Lean/ShortProducts.lean) | 公共基点的乘积展开；余项在合法范围时精确分离两级整数位 / Product expansion and exact quotient–remainder separation | 2 |
| [Centering.lean](../Lean/Centering.lean) | 保留符号的三重中心化展开；取消两侧相同项 / Signed centering expansion and exact equal-term cancellation | 2 |

工具链固定为 Lean 4.36.0，仅依赖 Std。逐条复跑命令见[中文 README](../README.md)或[English README](../README.en.md)。这次新增的三个文件均已执行 Lean 检查，并检查了所输出的公理依赖，未出现 `sorryAx`。
