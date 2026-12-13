# 文献与适用范围

按数学内容索引，不把命题名相似当成结论可直接套用。

| 文献 | 读哪里 | 要留意的限制 |
| --- | --- | --- |
| [Harper–Matthiesen–Shparlinski：Bounding the Additive Energy of Smooth Numbers](https://arxiv.org/abs/2612.05935) | 定理 1.1；§2.3、§3.4 的因子分解与计数 | 覆盖对数幂光滑阈值；给的是相对于平凡界的次幂节省，不要写成固定幂节省。 |
| [Majeed–Shparlinski：光滑数指数和的偶数阶矩](https://arxiv.org/abs/2506.22192) | 定理 1.1、1.3；检查阶数和光滑阈值 | 对六阶矩，两个定理的非平凡参数范围分别为 K>7 与 6<K<9，不能外推到 K=3/2。 |
| [OpenAI Math 007：乘法函数的通常二点相关](https://github.com/openai/math/blob/main/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf) | 引理 6.1：复制标签、相减消去偏移，再用秩与素因子个数计数；引理 7.2：森林编码。 | 高秩和独立性是实质条件。不要把来自同一等式的多条整除条件算成独立条件。 |
| [OpenAI Math 012：相邻整数的联合 Dickman 定律](https://github.com/openai/math/blob/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf) | [端点分解与傅里叶检测](https://github.com/openai/math/blob/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/kernel.tex) | 定理使用固定幂指数，不能直接令指数随规模趋零。 |

OpenAI Math 的 [007 Lean 范围](https://github.com/openai/math/blob/main/lean/docs/007.md)及 [012 Lean 范围](https://github.com/openai/math/blob/main/lean/docs/012.md)由原仓库说明，本资料库不声称独立复验两篇论文。
