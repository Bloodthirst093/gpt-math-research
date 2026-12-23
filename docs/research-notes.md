# 研究过程笔记

除了已复验的代码，这里也保留能公开的负结果和未验证想法。示例均为通用数学情形，不代表某道开放题已证或被反驳。

## F01 并列的同余条件未必独立

**状态：失败路线；有精确反例。** 设 R 在模 p 的剩余类上均匀分布，其中 p 是素数。若检查 r 次的都是 R≡0 mod p，这组检查通过的概率仍是 1/p，不是 p⁻ʳ。把同一差值写成多行不会提高秩。应用依赖独立行的估计前，要先在复制、相减或消元后重算秩。参见 [OpenAI Math 007 引理 6.1](https://github.com/openai/math/blob/main/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf) 里的秩条件。

## F02 模筛加近似等式不能替代精确相等

**状态：失败路线；有精确反例。** 固定 M≥1，令 N 是大于 M 的 M 的倍数。取 a=b=c=N、d=N+M。四个数同余模 M，落在同一二倍区间 ((N+M)/2, N+M]，等式的相对残差 M/N 可趋于零，但 a+b−c−d 恒为 −M，不等于零。若要凭分位截断推出精确等式，需另证无进位阈值或控制余数；仅有相对误差还不够。

## F03 把有符号的和逐项取绝对值可能毁掉抵消

**状态：失败路线；有精确反例。** 对 q≥2，将 q 个 q 次单位根相加得零，而绝对值之和等于 q。因此不能从绝对值上界的失败推断原有符号目标也失败。先分离确实可以单独估计的项，剩余部分再决定是否必须保留相位。

## F04 分别相同的两个模分布不能决定整数加性能量

**状态：纸笔论证；附精确有限检验（未做 Lean 形式化）。**

取素数 $p\ge5$，$p\equiv2\pmod3$，并令 $q=2p+1$。记 $[z]_p$ 为 $z$ 模 $p$ 在 $0,\ldots,p-1$ 中的代表元。定义
$
A=\{0,1,\ldots,p-1\},\qquad
f(x)=[x^3]_p,\qquad
b_x=f(x)+q[x-f(x)]_p,\qquad B=\{b_x:x\in A\}.
$
对于有限整数集 $C$，定义加性能量 $E(C)=\#\{(a,b,c,d)\in C^4:a+b=c+d\}$（计有序四元组）。则 $A,B\subset[0,pq)$、$|A|=|B|=p$，并且分别模 $p$ 和模 $q$ 的完整重数分布相同，但
$
E(A)=\frac{2p^3+p}{3},\qquad E(B)=3p^2-9p+15.
$
因此 $E(A)/E(B)\sim 2p/9$ 随 $p$ 增长而无界。

### 证明

- 因为 $q\equiv1\pmod p$，所以 $b_x\equiv x\pmod p$，从而 $B$ 中的元素互异；另一方面 $b_x\equiv f(x)\pmod q$。模 $p$ 的非零元素形成阶为 $p-1$ 的循环群，且 $\gcd(3,p-1)=1$，所以 $f$ 是排列。模两个模数分别检查，$A,B$ 都在剩余类 $0,\ldots,p-1$ 中各有一个元素；其余类为零。由定义 $0\le b_x\le(q+1)(p-1)<pq$。
- $A$ 的有序数对和重数依次为 $1,2,\ldots,p-1,p,p-1,\ldots,1$，故 $E(A)=p^2+2\sum_{j=1}^{p-1}j^2=(2p^3+p)/3$。
- 若 $b_x+b_y=b_u+b_v$，模 $p$ 得 $x+y\equiv u+v\equiv s$。模 $q$ 得 $f(x)+f(y)\equiv f(u)+f(v)$；两边都在 $[0,2p-2]$，小于 $q$，故为整数等式。再模 $p$ 得 $x^3+y^3\equiv u^3+v^3$。若 $s\ne0$，由 $x^3+y^3\equiv s^3-3sxy$ 得 $xy\equiv uv$，两对是同一个二次多项式的根，故无序对 $\{x,y\}=\{u,v\}$（含重数）。这些等和只贡献数对换序的基本项 $2p^2-p$ 的一部分。
- 若 $s=0$，则有 $(0,0)$ 或 $y=p-x$、$1\le x<p$。第一对的和为零。其余有 $f(x)+f(y)=p$。若 $[x-f(x)]_p=0$，即 $x=\pm1\pmod p$（非零），这两个有序数对的和为 $p$；否则两个相反的非零代表元之和为 $p$，于是另 $p-3$ 个有序数对的和全为 $p+pq$。三个和互异，也不会与 $s\ne0$ 的数对和相等（模 $p$ 已区分）。其中最后一个重数为 $p-3$ 的和增加 $(p-3)^2-2(p-3)$ 项；其余两组只贡献基本项。因此 $E(B)=2p^2-p+(p-3)^2-2(p-3)=3p^2-9p+15$。

满足 $p\equiv2\pmod3$ 的素数有无穷多个：若只有有限多个，取其乘积 $R$，则 $3R-1$ 必有一个模 $3$ 余 $2$ 的素因子，但它不整除 $R$，矛盾。

**适用范围：** 这是一般整数集反例，仅证明分开的模重数信息不能单独决定整数加性能量，不能推出联合模分布也相同；并未要求两集元素具有其他算术性质。

### 精确复算

将以下 JavaScript 保存为文件并用 Node.js 运行。枚举 $5\le p\le509$ 的全部 50 个满足条件的素数，检查集合、两张重数表、两条能量公式，共计 8,180,356 个有序数对（两集之和）。本库独立执行了下列代码，全部通过。

```js
const prime = n => {
  if (n < 2) return false;
  for (let d = 2; d * d <= n; d++) if (n % d === 0) return false;
  return true;
};
const histogram = (A, m) => {
  const h = Array(m).fill(0);
  for (const a of A) h[a % m]++;
  return h;
};
const energy = A => {
  const r = new Map();
  for (const a of A) for (const b of A)
    r.set(a + b, (r.get(a + b) || 0) + 1);
  return [...r.values()].reduce((s, v) => s + v * v, 0);
};
let checked = 0, pairs = 0;
for (let p = 5; p <= 509; p++) {
  if (!prime(p) || p % 3 !== 2) continue;
  const q = 2 * p + 1;
  const A = Array.from({length: p}, (_, x) => x);
  const B = A.map(x => {
    const f = x ** 3 % p;
    return f + q * ((x - f + p) % p);
  });
  if (new Set(B).size !== p || !B.every(b => 0 <= b && b < p * q))
    throw Error("set check failed: " + p);
  for (const m of [p, q]) {
    const hb = histogram(B, m);
    if (histogram(A, m).some((v, i) => v !== hb[i]))
      throw Error("histogram check failed: " + p);
  }
  if (energy(A) !== (2 * p ** 3 + p) / 3 ||
      energy(B) !== 3 * p ** 2 - 9 * p + 15)
    throw Error("energy check failed: " + p);
  checked++;
  pairs += 2 * p * p;
}
console.log({checked, pairs});
```

预期输出：`{ checked: 50, pairs: 8180356 }`。例如 $p=5$ 时 $E(A)=85,E(B)=45$；$p=509$ 时分别为 $87,914,989$ 和 $772,677$。有限检验用于辅助复现，普遍结论来自上述纸笔论证。

### 加强：即使所有真子集的联合模分布相同，能量仍可相差无界

**状态：纸笔论证；附精确有限检验（未做 Lean 形式化）。**

固定整数 $d\ge2$，取素数 $p\ge5$、$p\equiv2\pmod3$，以及任意互异素数 $q_1,\ldots,q_d>2p$，令 $Q=\prod_iq_i$。先在 $\mathbb F_p^d$ 中构造两个集合：

$$
U=\{(x_1,\ldots,x_{d-1},x_1+\cdots+x_{d-1})\},\qquad
V=\{(x_1,\ldots,x_{d-1},x_1^3+x_2+\cdots+x_{d-1})\},
$$

其中自由变量遍历 $\mathbb F_p$，各坐标取 $0,\ldots,p-1$ 中的代表元。对每个向量 $z$，通过中国剩余定理将其提升为 $[0,Q)$ 内唯一满足 $n\equiv z_i\pmod{q_i}$ 的整数。记两组提升为 $A_d,B_d$，均有 $p^{d-1}$ 个元素。

**结论。** 对 $\{1,\ldots,d\}$ 的每个真子集 $I$，$A_d,B_d$ 模 $\prod_{i\in I}q_i$ 的完整重数分布完全相同（因而有序数对和的模分布也相同）。但整数加性能量满足 $E(A_d)/E(B_d)=\Theta_d(p)$。

**证明。**

1. 删除任意一个坐标，$U,V$ 都恰好投影为 $\mathbb F_p^{d-1}$，每个向量出现一次。删除末坐标即保留自由变量；删除任一自由坐标则可由末坐标和其余坐标唯一恢复它，其中恢复 $V$ 的首坐标用到立方映射是排列。任意更小的坐标投影由这些分布进一步求边缘分布。CRT 将这些投影对应为相应乘积模数的重数分布。
2. 先计算群 $\mathbb F_p^d$ 内的有序四元组能量 $G$。$U$ 是大小 $p^{d-1}$ 的加法子群，故 $G(U)=p^{3d-3}$。对于 $V$，固定首坐标的数对和 $s$。若 $s\ne0$，立方和 $x^3+y^3=s^3-3sxy$ 决定乘积 $xy$，从而决定无序对；一个重数为 1 的对和 $(p-1)/2$ 个重数为 2 的对给出能量 $2p-1$。若 $s=0$，全部 $p$ 个有序数对的立方和均为零，能量为 $p^2$。对于其余 $d-2$ 个自由坐标，等和条件已确保它们对末坐标的线性贡献相消，每个坐标独立贡献 $p^3$。因此
   $$
   G(V)=((p-1)(2p-1)+p^2)p^{3d-6}=(3p^2-3p+1)p^{3d-6}.
   $$
3. 将群能量转为整数能量。每个整数数对和模 $q_i$ 的代表元就是两个对应坐标代表元的整数和，因为其值不超过 $2p-2<q_i$。因此整数和相等必然推出群和相等。反向看，一个群和至多对应 $2^d$ 种坐标整数和向量，而每种向量由 CRT 唯一确定整数和模 $Q$ 的剩余类；$[0,2Q)$ 内至多有两个对应整数。因此每个群和重数最多被分成 $2^{d+1}$ 个整数和重数。对每组使用 Cauchy–Schwarz，可得
   $$
   2^{-(d+1)}G(U)\le E(A_d)\le G(U),\qquad
   2^{-(d+1)}G(V)\le E(B_d)\le G(V).
   $$
   联立上式，能量之比介于 $2^{-(d+1)}p^3/(3p^2-3p+1)$ 和 $2^{d+1}p^3/(3p^2-3p+1)$ 之间。固定 $d$ 即为 $\Theta_d(p)$，而这样的 $p$ 有无穷多个。证毕。

例如 $d=3,p=41,(q_1,q_2,q_3)=(83,89,97)$ 时，两集各有 1,681 个元素。三张两模数乘积的重数表完全相同，但两集整数加性能量分别为 938,627,141 与 127,976,773。

**适用范围。** 这将前面的两个分别相同的模分布加强为任意固定数目的模数、所有真子集的联合分布。完整的 $d$ 模联合分布仍能区分两集。结论是一般整数集的信息不足反例，不要求其他算术限制。若需偶数且位于同一二倍区间，可将两个整数集同时映射为 $n\mapsto2(Q+n)$；这保留整数能量，并且因模数为奇数而保留所有上述模重数相等关系。

#### 加强版精确复算

将下面代码保存为 JavaScript 文件，用 Node.js 运行。九组固定参数覆盖 $d=2,\ldots,5$，共计 10,038,546 个有序整数数对。代码检查集合无重复、所有最大真子集（删除一个模数）的重数表相同、群能量公式及两侧整数转换界。较小的真子集由边缘分布得出。

```js
function inv(a, m) {
  let b = m, x = 1, y = 0;
  while (b) {
    const t = Math.floor(a / b);
    [a, b] = [b, a - t*b];
    [x, y] = [y, x - t*y];
  }
  if (a !== 1) throw Error("not coprime");
  return (x % m + m) % m;
}
function check(p, q) {
  const d = q.length, Q = q.reduce((a,b)=>a*b,1);
  const w = q.map(m => Q/m * inv((Q/m)%m,m));
  const lift = z => z.reduce((t,v,i)=>t+v*w[i],0)%Q;
  const A=[], B=[];
  for(let i=0; i<p**(d-1); i++){
    let j=i, x=[];
    for(let a=0;a<d-1;a++){x.push(j%p);j=Math.floor(j/p);}
    const s=x.reduce((u,v)=>u+v,0);
    A.push(lift([...x,s%p]));
    B.push(lift([...x,(s-x[0]+x[0]**3)%p]));
  }
  const histogram = (C,m) => {
    const h=new Map();
    for(const a of C) h.set(a%m,(h.get(a%m)||0)+1);
    return h;
  };
  const same=(a,b)=>a.size===b.size &&
    [...a].every(([r,v])=>b.get(r)===v);
  if(new Set(A).size!==A.length||new Set(B).size!==B.length) throw Error("duplicates");
  for(const m of q.map(m=>Q/m))
    if(!same(histogram(A,m),histogram(B,m))) throw Error("projection");
  const energies=C=>{
    const h=new Map(), g=new Map();
    for(const a of C) for(const b of C) h.set(a+b,(h.get(a+b)||0)+1);
    for(const [s,v] of h){
      let key=0;
      for(const m of q) key=p*key+(s%m)%p;
      g.set(key,(g.get(key)||0)+v);
    }
    const E=h=>[...h.values()].reduce((t,v)=>t+v*v,0);
    return [E(h),E(g)];
  };
  const [EA,GA]=energies(A), [EB,GB]=energies(B);
  if(GA!==p**(3*d-3)||GB!==(3*p*p-3*p+1)*p**(3*d-6)) throw Error("group energy");
  if(EA>GA||EB>GB||GA>2**(d+1)*EA||GB>2**(d+1)*EB) throw Error("transfer");
  return {p,q,size:A.length,EA,EB,GA,GB,pairs:2*A.length**2};
}
for(const [p,q] of [[5,[11,13]],[11,[23,29]],[17,[37,41]],[5,[11,13,17]],[11,[23,29,31]],[41,[83,89,97]],[5,[11,13,17,19]],[11,[23,29,31,37]],[5,[11,13,17,19,23]]]) console.log(JSON.stringify(check(p,q)));
```

本库已执行上述九组测试，全部通过；其中 $d=3,p=41$ 的输出为 `EA=938627141, EB=127976773, GA=4750104241, GB=339160241`。有限复算用于复现，不替代一般证明。

## U01 先按约束秩分组，再选择估计工具

**状态：待验证的一般策略。** 尝试先从精确方程中抽出标签矩阵，按消元后的秩分组：高秩用概率或计数界，低秩尝试从重复标签结构直接数。测试标准是同时给出每组的参数代价和解的上界；如果只是将低秩组换个名字，没给新上界，就不能声称有进展。

## U02 给随尺度变化的参数补统一误差

**状态：待验证的一般策略。** 比较既有定理的常数对参数的依赖，先找出哪一步只在固定参数下成立，再尝试用显式截断或有限分层得到统一误差。最先做的测试：在要使用的尺度代入误差项，检查它是否仍比主项小，而不是把逐点极限当作一致极限。
