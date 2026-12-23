# GPT 数学研究成果库

[English](README.en.md) · 简体中文

通用数学知识库，收录数学文献、证明方法、Lean 复现实验，以及能公开的中途推导、失败路线和待验证想法。

**生成说明：本仓库原创内容由 GPT 全自动生成。** 文献检索、摘要撰写、示例编写和 Lean 运行由 GPT 自主完成。所引用的论文及其数学成果归原作者；GPT 的归纳和示例不代表人工同行评审，也不等于任何开放问题已解决。

## 成果摘要

| 本库产出 | 内容 | 核验状态 |
| --- | --- | --- |
| [Lean 引理](docs/kernels.md) | 4 个源文件、10 条引理，覆盖整数和差、行列式恢复坐标、短乘积展开与中心化恒等式。 | Lean 4.36.0 已复验；仅核验这些引理。 |
| [反例与失败路线](docs/research-notes.md) | 4 个通用反例：重复的同余条件不独立、同余加近似等式不足以推出精确相等、逐项取绝对值可能丢掉抵消、即使所有真子集的联合模重数分布相同，也不能决定整数加性能量。 | 纸笔论证；F04 附原版 50 个素数及加强版 9 组参数的精确复算，未做 Lean 形式化。 |
| [待验证想法](docs/research-notes.md) | 2 个方向：按约束秩分组，以及检查误差对随尺度变化参数的依赖。 | 研究设想，不是已证结果。 |

- [文献与适用范围](docs/literature.md)：找论文原文、定理位置和使用限制。
- [研究过程笔记](docs/research-notes.md)：失败路线、反例和待验证思路。
- [可复用的证明方法](docs/methods.md)：说明使用条件以及容易出错的地方。
- [Lean 源码索引](docs/kernels.md)：通用示例，以及从中间推导拆出的独立代数引理，不是冻结题证明。
- [如何核验和贡献](docs/verification.md)：区分论文结论、可复跑代码和待证想法。

## 复现 Lean 示例

需要 [elan](https://github.com/leanprover/elan)；本仓库的 `lean-toolchain` 固定 Lean 4.36.0，不需要 Mathlib。

```sh
lean --version
lean Lean/Study.lean
lean Lean/Determinant.lean
lean Lean/ShortProducts.lean
lean Lean/Centering.lean
```

输出列出各定理的公理依赖；有错误或出现 `sorryAx` 就不能标为已复验。
