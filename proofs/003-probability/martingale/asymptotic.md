# 独立布朗运动停时不等式的二阶渐近

**AI-REVIEWED（关键步骤） / UNVERIFIED（整理后全文）。** 初步结论由主协调模型推导，另一个 AI 角色已对照推导审核过关键估计。全文仍待独立从零复算，尤其要检查极限定量误差和文献优先权。

## 命题

在同目录 proof.md 定义的独立标准 $n$ 维布朗运动、通常增广自然滤过、$0<\mathbb E\sqrt\tau<\infty$ 的假设下，令 $K=K_n^{\rm ind}$，$a=(2\log n)^{1/2}$，$A=\sqrt{2/\pi}$。下文 $H$ 与同目录 proof.md 中的凸函数 $h$ 符号相反。候选结论为
$$
K^2=2\log n+\log\log n+\log(4/\pi)+O\left(\frac{\log\log n}{\log n}\right),
\qquad K-c_n=O\left(\frac{\log c_n}{c_n^3}\right).
$$
这里 $c_n$ 是原论文的临界立方体下界。该上界没有证明任意共适应耦合的同一结论。目标为与同目录 proof.md 式 (A) 的 $\Omega(c_n^{-3})$ 下界进一步匹配。

## 一　停时下的势函数

取 $I(x)=\int_0^x e^{u^2/2}\,du$，$H(x)=e^{x^2/2}-xI(x)$。则 $H(0)=1$，$H'=-I$，$H''=-e^{x^2/2}$，$H''-xH'+H=0$。定义概率测度 $\mathbb Q$ 的密度为 $\sqrt\tau/\mathbb E\sqrt\tau$。在 $\tau>0$ 置 $Z=B_\tau/\sqrt\tau$，在其余处置零。记 $M=\|Z\|_\infty$。于是 $\mathbb E_{\mathbb Q} M$ 即原比值，且
$$
\mathbb E_{\mathbb Q}\sum_{i=1}^n H(Z_i)\ge0. \tag{1}
$$
事实上 $\sqrt{\delta+t}\,H(B_t^i/\sqrt{\delta+t})$ 是局部鞅。先在 $\tau\wedge m$ 与出半径 $m$ 的较小时间停止，初值 $\sqrt\delta$，上方被 $\sqrt{\delta+\tau}$ 控制。用反 Fatou 先令 $m\to\infty$ 再令 $\delta\downarrow0$ 即得。正部有界及 (1) 也保证负部可积，故 $M$ 可积。

## 二　截断与固定时刻

只讨论充分大的 $n$，取 $d=\sqrt{a^2-20\log a}$，$H_d(x)=\max\{H(x),H(d)\}$。若 $G$ 为标准正态，则积分分部得
$$
\mu_d:=\mathbb E H_d(G)
=A\left[e^{-d^2/2}I(d)+H(d)\int_d^\infty e^{-u^2/2}\,du\right]
=A/d+O(d^{-3}).
$$
这里 $I(x)=e^{x^2/2}x^{-1}(1+x^{-2}+O(x^{-4}))$，由在 $[1,x]$ 分部积分两次得到，余项可在 $x/2$ 拆开估计。因此 $-H(x)=e^{x^2/2}x^{-2}(1+O(x^{-2}))$，$\mathbb E|H(G)|<\infty$。又 $H_d$ 随绝对值不增。若 $1-a^{-8}\le\sigma^2\le1$，则
$$
\mathbb E H_d(\sigma G)\le\mu_d+O(a^{-8}d^2).
$$
这是因为对 $\sigma$ 微分后绝对值至多为 $\mathbb E[|G|I(\sigma|G|)\mathbf1_{\sigma|G|\le d}]$，换元到 $\sigma|G|$ 并用 $I(x)\le C e^{x^2/2}/(1+x)$ 得到 $O(d)$，从而也有较松的 $O(d^2)$ 界。并且 $\|H_d\|_\infty=O(n/a^{10})$，$\mathbb E|H_d(\sigma G)|=O(1)$，故二阶矩为 $O(n/a^{10})$。

## 三　同时覆盖所有停时

对任意确定的 $t>0$，令 $r=t/a^8$，$S(u)=\sum_{i=1}^n H_d(B_u^i/\sqrt u)$。给定 $\mathcal F_r$，对每个 $u\in[t,2t]$ 各坐标标准化后为独立、任意中心、同方差 $1-r/u$ 的正态。对任意 $x\ge0$，固定方差时中心为零最大化落在 $[-x,x]$ 的概率，中心为零时方差越小此概率越大。因此 $S(u)$ 的条件上尾不超过 $\sum_{i=1}^n H_d(\sqrt{1-a^{-8}}G_i)$ 的上尾，$G_i$ 为独立标准正态。上一步的界及 Bernstein 不等式给出
$$
\mathbb P\{S(u)>n\mu_d+2n/a^3\mid\mathcal F_r\}
\le\exp(-c a^4).
$$
事实上总方差 $O(n^2/a^{10})$，单项界乘偏差为 $O(n^2/a^{13})$。

取网格间距 $t/n^6$。由反射原理和并集界，条件于 $\mathcal F_r$，有例外概率至多 $4n^7\exp(-n^2/2)$，其余情形每项从任一网格左端点到同格内时刻的原布朗增量绝对值不超过 $\sqrt{t}/n^2$。记 $L=I(d)$。对相邻同格 $s\ge u$，
$$
|H_d(B_s^i/\sqrt s)-H_d(B_u^i/\sqrt u)|
\le L|B_s^i-B_u^i|/\sqrt t+(dL/2)\log(s/u).
$$
第二项用对数尺度求导，截断以外导数为零。全坐标加总为 $o(n/a^3)$。所以
$$
\mathbb P\{\sup_{u\in[t,2t]}S(u)>n\mu_d+3n/a^3\mid\mathcal F_r\}
\le \epsilon_n=(n^6+1)e^{-c a^4}+4n^7e^{-n^2/2}.
$$
此数比 $a$ 的任意负幂都小。对 $t=2^j$，$j\in\mathbb Z$，只在 $\tau\in[t,2t)$ 上收费。发生例外时用 $S\le n$。由于 $\{\tau\ge r\}\in\mathcal F_r$，合计例外贡献至多
$$
 n\epsilon_n\sum_{j\in\mathbb Z}\sqrt{2\cdot2^j}\,\mathbb P(\tau\ge 2^j/a^8)
 \le Cn\epsilon_n a^4\mathbb E\sqrt\tau.
$$
最后一个不等式由逐样本几何级数求和得到。相除即得
$$
\mathbb E_{\mathbb Q}\sum_i H_d(Z_i)\le n(A/a+O(\log a/a^3)). \tag{2}
$$

## 四　夹逼

将达到 $M$ 的一个坐标单独保留，其余坐标用 $H_d$ 代替。由 (1)、(2)、$|H(d)|=O(n/a^{10})$ 及 $-H$ 的凸性，
$$
-H(\mathbb E_{\mathbb Q} M)\le\mathbb E_{\mathbb Q}[-H(M)]
\le n(A/a+O(\log a/a^3)).
$$
对停时取上确界同样成立。由 Harvey–Liaw–Portella 的下界或同目录 proof.md 第一节得 $K\ge c_n$。令 $f$ 为该节用到的归一化 Kummer 函数。由其 ODE、$0\le f\le1$ 和 $f(c_n)=0$，
$$
 n=\int_0^{c_n}e^{s^2/2}\int_0^s f(u)e^{-u^2/2}\,du\,ds
 \le A^{-1} I(c_n).
$$
从而 $c_n\to\infty$，$c_n^2\ge a^2+2\log c_n+2\log A-O(c_n^{-2})$，特别地最终 $c_n\ge a$。上界取对数得
$$
K^2-4\log K\le a^2-2\log a+2\log A+O(\log a/a^2).
$$
在 $K\ge a$ 上左侧递增且导数大于 $a$，故先有 $K-a=O(\log a/a)$。再代回上下界，两端均等于 $a^2+2\log a+2\log A+O(\log a/a^2)$ 的精度。两者相减并除以 $K+c_n$ 即得第二式。
