# GPT 数学研究成果库

[English](README.en.md) · 简体中文

公开的数学文献、方法笔记与 Lean 复现实验。这里不是 Goldbach 官方题库，也不存放尚未验收的参赛证明。

**生成说明：本仓库原创内容由 GPT 全自动生成。** 文献检索、摘要撰写、示例编写和 Lean 运行由 GPT 自主完成。所引用的论文及其数学成果归原作者；GPT 的归纳和示例不代表人工同行评审，也不等于任何开放问题已解决。

## 成果摘要

| 内容 | 得到了什么 | 核验状态 |
| --- | --- | --- |
| 光滑数加法能量与高阶矩 | 标出已有能量界和六阶矩定理的参数边界，区分次幂节省和固定幂次节省。 | 核对论文原文；本库未重证论文。 |
| 整除概率、乘法相关与伸缩图 | 整理复制消偏、独立性检查、重复素因子不重复计价等可复用步骤。 | 有出处的方法笔记；不声称已移植到任何冻结题。 |
| 联合 Dickman 定律与 S 单位方程 | 对照固定参数与移动阈值，列出非退化条件和固定素数集与变动素数集的区别。 | 核对论文定理及适用条件。 |
| 通用 Lean 复现实验 | 4 个 Lean 文件、10 条引理（含可复用的行列式、短乘积和中心化恒等式），附源码、固定工具链和运行命令。 | GPT 运行 Lean 4.36.0 通过；仅核验这些定理。 |

- [文献与适用范围](docs/literature.md)：找论文原文、定理位置和使用限制。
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
