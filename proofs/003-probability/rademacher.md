# 第三候选　Rademacher 和

**OPEN**　[Hollom–Portier, arXiv:2306.07811, Conjecture 6.2 第一段](https://arxiv.org/pdf/2306.07811#page=23)。对 $S=\sum a_i\varepsilon_i$，独立均匀符号和、$\sum a_i^2=1$，目标为 $\Pr(S>\sqrt2)\le1/8$。三等权取等。严格大于不可改。此处仅存初筛结果。

**UNVERIFIED**　若前三大绝对权重 $a\ge b\ge c$ 满足 $c\ge4\sqrt2/11$，则以上界成立。令 $W$ 为余和，$\sigma^2=\mathrm{Var}\,W$，$t=\sqrt2-a-b\ge0$，$r=c-t$。

先考虑 $\sigma\le t\le c$。给定前三个符号，全正的条件概率为 $1-\Pr(W\ge r)$，非空负号集 $J$ 的条件概率为 $\Pr(W>r+h_J)$，$h_J=2\sum_{i\in J}a_i-2r$。三个单负项的 $h_J$ 至少 $2\sigma$，其余四项至少 $4\sigma$。沿 $W$ 的部分和首次到达或超过 $r$，$r=0$ 时取零时刻。超出量 $z$ 不超过末步幅度，故条件余和 $R$ 对称，方差 $v\le\sigma^2-z^2$。由配方，$2\sigma-z\ge\sqrt{3v}$，$4\sigma-z\ge\sqrt{15v}$。若 $v>0$，七个指示之和至多
$$
3\mathbf1_{\{R>\sqrt{3v}\}}+4\mathbf1_{\{R>\sqrt{15v}\}}\le R_+^2/v.
$$
条件期望不超过 $1/2\le\Pr(R\ge-z)$。$v=0$ 或从未到达时七项全为零。积分得到七项和至多 $\Pr(W\ge r)$，再将八项平均即可。

一般取 $c\ge4\sqrt2/11$，则 $r>0$，$\sigma=0$ 可直接处理。令 $u=r/\sigma$，$h=(t+c)/\sigma$。由 $a,b\ge c$ 及 $\sigma^2\le\sqrt2 t-t^2/2-c^2$ 得
$$
 u\ge\sqrt2/5,\qquad 5h^2-4hu-17u^2\ge16.
$$
若 $u\ge1$，代入 $h=u+2$ 左侧为 $20+12u-16u^2\le16$，故 $h\ge u+2$，即 $t\ge\sigma$，用上段。否则单负项门槛至少为 $h\sigma$，其余四项门槛至少为 $(2h+u)\sigma\ge3\sqrt2\sigma$。[Bentkus–Dzindzalieta 定理 1.1](https://arxiv.org/pdf/1307.3451) 给出七项和不超过 $3.18(3\bar\Phi(h)+4\bar\Phi(4.2))$，$\bar\Phi$ 表示标准高斯上尾。再用 Hollom–Portier 原文中双侧尾概率下界和对称性。

| $u$ | $h$ 下界 | 七项和上界 | $\Pr(W\ge r)$ 下界 |
|---|---:|---:|---:|
| $[\sqrt2/5,1/\sqrt7]$ | 1.97 | 0.239 | $1/4$ |
| $(1/\sqrt7,1/\sqrt3]$ | 2.07 | 0.187 | $3/16$ |
| $(1/\sqrt3,1]$ | 2.32 | 0.099 | $7/64$ |

可用 $\bar\Phi(x)\le\phi(x)(x^2+2)/(x^3+3x)$ 及 $\phi(x)<(2/5)/\sum_{k=0}^{16}(x^2/2)^k/k!$ 检查数值。若再推进须核对引用版本、各区间端点和常数。此方法未覆盖六等权附近，困难是用同一余和同时估计多个门槛。
