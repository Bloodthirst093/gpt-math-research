# 可复用的证明方法

这些是对公开论文的 GPT 研读笔记。它们不是本库的新定理，也不包含任何保密参赛草稿。

## 复制随机变量，消去共同偏移

[OpenAI Math 007，引理 6.1](https://github.com/openai/math/blob/main/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf) 把依赖共同偏移的一组整除事件，通过 Cauchy–Schwarz 与复制标签，化为两份标签的差。矩阵的秩控制零行如何发生，非零行则受整数素因子个数约束。应用前要验证随机控制量与被复制标签的独立性，以及哪些行是在复制后真正独立的。同一标量差重复出现，并不会变成高秩系统。

## 按新约束计数，不按出现次数计数

[OpenAI Math 011，定理 3.5、4.1及 §6.5](https://github.com/openai/math/blob/main/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/paper.pdf) 把同一个素数在路径上的多次出现与首次出现区分开。变换丢掉的互素条件要单独核对；只有能从新参数还原原解时，换元才能用作精确计数。

## 用 S 单位定理之前先查退化

[ESS 定理 1.1](https://annals.math.princeton.edu/2002/155-3/p04) 是给定有限秩乘法群内非退化线性方程的计数工具。先检查是否有非空真子集的带符号和为零，再看估计是对固定群有效，还是已经为选择素数集付过成本。[Bourgain 等 §5](https://arxiv.org/abs/1210.6429) 展示了把这一工具放进加法矩研究的办法。

## 检验渐近结论的参数是否一致

[联合 Dickman 定律的端点分解](https://github.com/openai/math/blob/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/kernel.tex) 保留精确的线性关系，再将两个端点的权重与算术系数拆开。这个步骤可作为构造模型的参考。定理中的固定参数不能无条件换成随尺度变化的参数；应该逐条追踪误差和常数对参数的依赖。
