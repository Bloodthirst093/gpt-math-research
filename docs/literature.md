# 文献与适用范围

按数学内容索引，不把命题名相似当成结论可直接套用。

| 文献 | 读哪里 | 要留意的限制 |
| --- | --- | --- |
| [Harper–Matthiesen–Shparlinski：Bounding the Additive Energy of Smooth Numbers](https://arxiv.org/abs/2612.05935) | 定理 1.1；§2.3 引理 2.4 的既约剩余类上界；§3.3 的典型解计数 | 覆盖对数幂光滑阈值；给的是相对于平凡界的次幂节省，不要写成固定幂节省。 |
| [de la Bretèche–Drappeau：多项式的光滑值](https://ems.press/journals/jems/articles/16725) | 定理 1.3、式 (1.5)、§4：保留一个因子的光滑性，用另一个因子上的光滑除数转为算术级数计数。 | 固定整系数多项式有至少两个不成比例的一次因子时，上界为 `x ρ(u)^(8/5+o(1))`，其中 `u=log x/log y`。此结论要求 `y ≥ (log x)^ψ(x)`、`ψ(x)→∞` 且 `y≤x`；不据此外推到固定对数幂阈值或随规模变化的系数。 |
| [Matthiesen–Wang：Smooth Numbers Are Orthogonal to Nilsequences](https://arxiv.org/pdf/2211.16892v2#page=4) | 定理 1.3、§10.3：用伪随机上界函数与广义 von Neumann 定理从幂零序列正交转到线性型计数。 | 线性型须两两在有理数域上线性无关；固定正体积凸域内的加权渐近式要求 `Ψ(N,y) > N/log_8 N`，且 `½ log_3 N ≤ y′ ≤ (log N)^K′`、`y ≤ N^η`；这里 `log_k` 是迭代 k 次的对数，不是对数的 k 次幂。误差依赖系数界，不能当作对增长系数或更稀疏集合的统一估计。 |
| [Majeed–Shparlinski：光滑数指数和的矩](https://arxiv.org/abs/2506.22192v1) | 定理 1.1、1.3、推论 1.4。 | 设 `y=(log x)^(K+o(1))`。对六阶矩，两定理给出非平凡界的参数范围分别是 `K>7` 与 `6<K<9`；推论 1.4 的四阶矩结果要求 `K>12`。 |
| [Drappeau–Granville–Shao：支持在光滑数上的乘法函数与大筛](https://arxiv.org/abs/1704.04831v2) | 定理 5.1：对本原狄利克雷特征求二阶和，右端用 `Ψ(x,y)` 乘以光滑整数上的系数平方和。 | 要求 `y≥(log x)^C`；本条的模数上限是 `min(y^c, exp(c log x/log log x))`。不要把论文其他等分布定理的模数范围用在这一条上。 |
| [Shparlinski：光滑数的特征和](https://arxiv.org/abs/1705.10148v2) | 定理 1.1：用光滑数大筛控制本原特征和偏大的例外数量，并给出对截断点 `t∈[z,x]` 的统一界。 | 设 `y≥(log x)^C₀`、`y≤z`；模数上限为 `min(y^c₀, exp(c₀ log z/log log z))`，偏差参数须满足 `Δ≥max(1/z,y^(−κ))`。 |
| [Dong–Wang–Zhang–Zhao：乘法加权特征和与 ζ 和的高阶矩](https://arxiv.org/html/2612.04883v1) | 定理 1.1、引理 2.3 与 §2 的证明：用狄利克雷卷积把权重拆成固定的特征扭转和可求和的误差，再用 Minkowski 转移矩界。 | 对奇素数模 `q`、固定实数 `k>2`，定理在模 `rq` 的 GRH（`r` 为参考特征的导子） 和有限的加权偏差 `Dₐ(f;b)` 下，在 `2≤x≤q` 给出 `O(x^k H_q(x)^((k−1)^2))`，其中 `H_q(x)=log(2 min(x,q/x))`。其余假设不变，仅有 `D₀` 有限时，上端改为 `q^(1−ε)`。这是对非主特征的平均矩，不能当成任意乘法权重或逐个特征的上界。 |
| [OpenAI Math 007：乘法函数的通常二点相关](https://github.com/openai/math/blob/main/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf) | 引理 6.1：复制标签、相减消去偏移，再用秩与素因子个数计数；引理 7.2：森林编码。 | 高秩和独立性是实质条件。不要把来自同一等式的多条整除条件算成独立条件。 |
| [OpenAI Math 012：相邻整数的联合 Dickman 定律](https://github.com/openai/math/blob/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf) | [端点分解与傅里叶检测](https://github.com/openai/math/blob/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/kernel.tex) | 定理使用固定幂指数，不能直接令指数随规模趋零。 |

| [OpenAI Math 011：加权伸缩图与光滑平移素数](https://github.com/openai/math/blob/main/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/paper.pdf) | 定理 3.5、4.1、6.1；§6.5 的精确换元。 | 伸缩图对重复素数保留相关性；正文的粗因子假设不能随意删掉。 |
| [Orponen、de Saxcé、Shmerkin：乘法卷积的傅里叶衰减](https://arxiv.org/abs/2309.03068v2) | 定理 1.5：固定 `n≥2`，取 `s_j∈(0,1]` 且 `Σ s_j>1`。若 `[-1,1]` 上各概率测度的尺度平滑 `s_j`-能量满足该定理的上界，则乘法卷积在对应频段有幂次衰减。 | 这里用的是各因子在指定尺度的能量，不是只数支撑点；定理的常数依赖因子数和能量指数。 |
| [Bourgain–Garaev：素数域中的倒数和集与多线性克洛斯特曼和](https://www.mathnet.ru/eng/im8070) | 定理 5、6：在素数模下计数两组各 `k` 个倒数等和的解。定理 5 处理 `[1,N]` 的可逆输入，定理 6 将输入限制为其中的素数；前者有对数因子，后者没有。 | 两个估计的共同尺度是 `(N^(2k−1)/p+1)N^k`。即使只保留素数，式中的 `N` 仍是区间端点，不是所选集合的基数。 |
| [Garaev–Shparlinski：短区间模逆的分布](https://arxiv.org/pdf/2304.07953v1#page=3) | 定理 1.1、§3.1：取一批光滑整数的最小公倍数 `m`，选择 `p≡−1 (mod m)`，使对应的模逆集中在一段短区间。 | 对每个固定 `A>1` 和充分大的整数 `N`，存在素数 `p` 满足 `(log p)^A ≍ N`，且 `1,…,N` 的归一化模逆偏差有正的常数下界。这是特定素数上的下界，不是所有模数的结论。 |
| [Evertse–Schlickewei–Schmidt：乘法群中的线性方程](https://annals.math.princeton.edu/2002/155-3/p04) | 定理 1.1；与 [Bourgain 等 §5](https://arxiv.org/abs/1210.6429) 对读如何用于加法矩。 | 必须排除真零子和；素数集若随样本变化，枚举其选择还会产生额外代价。 |
| [Harper：光滑数指数和限制估计](https://arxiv.org/abs/1408.1662) | 定理 2.1；核对适用的光滑阈值与矩阶。 | 范围依赖矩阶，不要把结论直接移到更稀疏的尺度。 |
| [de Dios Pont、Greenfeld、Ivanisvili、Madrid：离散立方体上的加法能量](https://arxiv.org/abs/2112.09352v3) | 定理 3：对于 `A ⊆ {0,1}^d` 和 `2 ≤ k ≤ 10`，两边各有 `k` 项的等和计数至多为 `|A|^{log₂(binomial(2k,k))}`，完整立方体取等。 | 定理 1 估计的是多对元素共用同一个差的计数。除 `k=2` 外，不要把两个定义混用。 |
| [Shao–Sun：离散立方体上的高阶加法能量](https://arxiv.org/abs/2610.07490v1) | 推论 1.1 与命题 5.1：利用一维傅里叶范数不等式刻画 `A ⊆ {0,…,n−1}^d` 的最优能量指数，并给出固定 `m ≥ 2`、`n → ∞` 的渐近式。 | 结论在原坐标的整数格点上计数；投影后是否出现新的等和关系，需另外核验。 |
| [Bourgain：有限域上的指数和](https://www.math.ias.edu/files/avi/Bourgain_expon2.pdf)；[一般模数下的和积与指数和](https://www.numdam.org/item/10.1016/j.crma.2007.01.019.pdf) | 前者定理 A：素数域中的多线性乘积相位；各因子有固定幂次下界，且基数之积大于模数的 `1+δ` 次幂。后者定理 2：一般模数中，从所有足够大因子的剩余类上不集中推出多线性指数和节省。 | 后者的乘积因子数依赖不集中参数，不是前者去掉素数假设后的原样结论。 |
| [Baker–Munsch–Shparlinski：稀疏模数大筛](https://arxiv.org/abs/2103.12659) | 定理 1.1；检查模数集的算术输入。 | 若大筛本身需要相关集合的能量界，不能拿它循环地证明同一个界。 |
| [Kunis：多元三角多项式的正权求积](https://arxiv.org/pdf/2608.11915v1#page=6) | 定理 3.3、§2 的带宽定义：平移测试函数，使所有节点上的取值非正，但整域积分为正，从而反证求积精确性。 | 在单位环面上，若正权求积对所有逐坐标频率不超过 `2n` 的三角多项式精确，则环绕无穷范数下的覆盖半径至多 `2^(d−1)/(2n+1)`。这是必要条件；论证依赖权重为正，不直接覆盖带符号权重。 |
| [Lemieux–L’Ecuyer：随机平移格点规则的方差](https://www.informs-sim.org/wsc00papers/070.PDF#page=2) | §2 命题 1：给整个格点集加上同一个均匀平移，而不是分别移动每个采样点。 | 对平方可积的被积函数，等权估计无偏，方差等于对偶格中非零频率的傅里叶系数模平方之和。该方差公式以均匀平移为前提，不保证每次误差都小，也不保证方差低于同样本数的独立蒙特卡洛。 |
| [Trefethen–Weideman：周期梯形求积与傅里叶混叠](https://people.maths.ox.ac.uk/trefethen/sirev56-3_385.pdf#page=12) | §3 式 (3.17)、推论 3.3：在一整周期的 `N` 点等距梯形求积中，误差仅由非零的 `N` 倍频系数贡献；三角多项式的最高绝对频率小于 `N` 时精确。 | 整周期等距节点和等权是这条混叠公式的前提。删掉节点或改变权重后，要重新计算保留的频率。 |
| [Drappeau：光滑数除数的平均分布](https://arxiv.org/abs/1511.09305) | 引言“Divisors of friable numbers on average”一节：先对每个数均匀选取一个除数，再对光滑数取平均。 | 平均后的高斯型结论不等于逐个整数都服从同一分布，也没有给出两个整数除数的联合分布。 |
| [Rudnev：三维点与平面的关联数](https://arxiv.org/abs/1407.0426) | 查看 三维射影空间中的主关联定理：点和平面数不对称；共线退化项不能丢。 | 正特征下有规模条件，特征 2 不在该定理范围内；总关联数与两个平面共有多少点是不同统计量。 |
| [Mangerel：光滑模数算术级数中的平方自由数](https://doi.org/10.1017/fms.2021.67) | 定理 1.1、§6：展开平方自由指示量后，用逆平方同余及指数和控制误差。 | 对平方自由且 `X^η`-光滑的模数 `q ≤ X^(196/261−ε)`，要求 `0 < η < 1/522`、`gcd(a,q) ≤ X^ε`，误差为 `O_ε(X^(1−δ)/q)`。这里光滑的是模数，不是被计数的整数；不能当作同时限制样本为光滑数的估计。 |
| [Pascadi：大模数下光滑数的算术级数分布](https://doi.org/10.1112/S0010437X2500747X) | 定理 1.1：对固定的非零剩余类参数，模数可平均至 $x^{66/107-\varepsilon}$。 | 光滑阈值要求 $y\ge(\log x)^{C(A,\varepsilon)}$；固定剩余类的平均界不是随模数变化的最坏剩余类界。 |
| [Pascadi：素数与光滑数的分布指数](https://arxiv.org/abs/2505.00653v2) | 定理 1.5 将光滑数的模数平均范围推进到 `q≤x^(5/8−ε)`；定理 6.4 还允许剩余类写作 `a₁/a₂ mod q`，其中 `a₁,a₂` 互素、`0<|a₁a₂|≤x^δ`。 | 两条都要求 `(log x)^C≤y≤x^(1/C)`。定理 1.5 固定非零剩余类；精细版本也不是对任意随模数变化的剩余类取最大值。 |
| [Sarvagya Jain：小素因子整数的和](https://arxiv.org/html/2611.21136v1) | v1 定理 2、§2 的证明：模数平均至 `q≤x^(153/256−ε)`，允许既约剩余类写成 `a₁/a₂ mod q`，并在每个模数内对计数上端点取上确界。 | 对任意 `ε,A>0` 和固定正整数 `k`，存在 `C,δ>0`；要求 `(log x)^C≤y≤x^(1/C)`、`0<abs(a₁)≤x^(1+δ)`、`0<abs(a₂)≤x^δ`、`gcd(a₁,a₂)=gcd(q,a₁a₂)=1`。带 `τ_k(q)` 权重的平均误差为 `O(Ψ(x,y)/(log x)^A)`；不是对任意随模数变化的剩余类取上确界。 |
| [Hardy–Xu：光滑数的特征和](https://arxiv.org/abs/2607.00592) | 摘要与主定理：在指定范围内，对模 $q$ 的乘法特征取平均可获得优于平方根量级的结果。 | 条件包括 $y\ge(\log x)^6$、$q\ge x^{1+\varepsilon}$；这不是对每个特征或对加法指数和的界。 |
| [Bourgain：一般模数的和积与指数和](https://www.numdam.org/item/CRMATH_2007__344_6_349_0/) | 定理 1、2：模数可任意，但输入集合必须在足够大的约数投影上满足分散条件。 | 乘积指数和针对独立的输入集合和本原频率；带依赖的因子选择不能直接套用。 |
| [Alon–Ruzsa–Solymosi：On Sums and Products Along the Edges, II](https://web.math.princeton.edu/~nalon/PDFS/sumprodII.pdf#page=2) | 定理 4：对每个 $0\le\nu\le2/3$，存在任意大的 $n$，使某个 $n$ 元整数集及其图有 $\widetilde{\Omega}(n^{1+\nu})$ 条边，沿边的和集与积集大小之和为 $\widetilde O(n^{4(1+\nu)/5})$。 | 波浪号隐藏对数因子。这是特定整数集与配对图的存在性构造，不是任意整数集的上界，也不是所有有序对的结论。 |
| [Koukoulopoulos：Localized factorizations of integers](https://dms.umontreal.ca/~koukoulo/documents/publications/locfact.pdf#page=2) | 定理 1–2：多个因子分别落入 $(y_i,2y_i]$ 时，计数的是可如此分解的单个整数；定理 2 是 $(x/2,x]$ 内无平方因子整数的 $\varphi(n)/n$ 加权计数。 | 固定因子数，要求 $2^{k+1}\prod_i y_i\le x/y_1^\delta$；对数尺度的计数界并不控制两个不同整数同时满足因子条件的频率。 |
| [Mudgal：Diameter-free estimates for the quadratic Vinogradov mean value theorem](https://doi.org/10.1112/plms.12489) | 定理 1.1：在非空有限实数集 $A$ 上，对一个固定次数 $d\ge2$ 的实多项式，同时比较两组各 $s\ge3$ 个输入之和与多项式值之和；计数至多 $\ll_{d,s}|A|^{2s-3+\eta_s}$，其中 $\eta_3=1/2$，$s\ge4$ 时 $\eta_s=(1/4-1/7246)2^{4-s}$。 | 上界独立于集合直径，但要求同一个非线性多项式；不适用于直线或随元组改变的函数。 |
| [Shkredov：On some multiplicative properties of large difference sets](https://arxiv.org/pdf/2301.09206#page=2) | 定理 3：对平方自由模数 $q$，二维集合 $A,B\subset(\mathbb Z/q\mathbb Z)^2$ 的密度满足 $\alpha>\beta>0$ 时，坐标差的乘积集合覆盖某个 $d(\mathbb Z/q\mathbb Z)^\times$。 | 结论是存在性及覆盖，不是表示数上界。论文的 $d$ 界依赖素因子数与较小密度；不能忽略两者直接推断覆盖原始单位群。 |
| [Egidi、Veselić：Scale-free unique continuation estimates and Logvinenko–Sereda theorems on the torus](https://arxiv.org/pdf/1609.07020#page=7) | 定理 2.1、式 (14)：若周期函数的 Fourier 频率支撑在单个边长向量为 $b$ 的矩形内，观测集合在 $\mathbb R^d$ 上为 $(\gamma,a)$-厚，且 $0<a_j\le 2\pi L_j$，则对 $1\le p\le\infty$，全域 $L^p$ 范数至多为观测域范数的 $(c^d/\gamma)^{c a\cdot b+(6d+1)/p}$ 倍。 | 常数不依赖频率矩形的位置；厚度是针对每个平移后的观测盒，不是只要求正的全局测度。多矩形覆盖见另一个定理。 |

OpenAI Math 的 [007 Lean 范围](https://github.com/openai/math/blob/main/lean/docs/007.md)及 [012 Lean 范围](https://github.com/openai/math/blob/main/lean/docs/012.md)由原仓库说明，本资料库不声称独立复验两篇论文。
