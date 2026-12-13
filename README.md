# 数论研究资料库

公开的数论文献与 Lean 复现实验。这里不是 Goldbach 官方题库，也不存放尚未验收的参赛证明。

- [文献与适用范围](docs/literature.md)：找论文原文、定理位置和使用限制。
- [Lean 示例](Lean/Study.lean)：四元组加法碰撞、消去公共平移、整数整除条件的差分。都是独立教学示例，不是冻结题证明。
- [如何核验和贡献](docs/verification.md)：区分论文结论、可复跑代码和待证想法。

## 复现 Lean 示例

需要 [elan](https://github.com/leanprover/elan)；本仓库的 `lean-toolchain` 固定 Lean 4.36.0，不需要 Mathlib。

```sh
lean --version
lean Lean/Study.lean
```

输出列出各定理的公理依赖；有错误或出现 `sorryAx` 就不能标为已复验。
