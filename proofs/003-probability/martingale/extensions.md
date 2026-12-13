**UNVERIFIED · 补充推导**　适用共适应版本，尚待独立复核。

## 二维切换构造的两个推论

### 一次选定耦合与一般矩

沿用二维切换构造，网格固定为 $1$，此后不再更改过程 $X$。对 $0<p<2$ 定义
$$
h_p(x)=-M(-p/2,1/2,x^2/2),\qquad h_p(a_{2,p})=1,\quad a_{2,p}>0.
$$
则同一个耦合对所有这些 $p$ 均满足
$$
\sup_{0<\mathbb E\tau^{p/2}<\infty}
\frac{\mathbb E\|X_\tau\|_\infty^p}{\mathbb E\tau^{p/2}}
=\sup_{\widetilde X,\tau}
\frac{\mathbb E\|\widetilde X_\tau\|_\infty^p}{\mathbb E\tau^{p/2}}
=a_{2,p}^p.
$$
右侧上确界取所有二维共适应布朗耦合和符合左侧矩条件的停时。

**证明。** 由幂级数，$h_p$ 是 $-1$ 加上系数全正的正偶次幂级数，因此在非负半轴递增、凸，在 $[0,\infty)$ 上 $g_p(s)=h_p(s^{1/p})$ 也凸。写 $a=a_{2,p}$。由 $g_p$ 在 $a^p$ 处切线不等式及 $h_p(0)=-1$，
$$
h_p(x)+h_p(y)\ge g_p'(a^p)(\max(|x|,|y|)^p-a^p).
$$
方程 $h_p''-xh_p'+p h_p=0$ 使
$$
(\delta+t)^{p/2}\sum_{i=1}^2 h_p\left(\frac{\widetilde X_t^i}{\sqrt{\delta+t}}\right)
$$
成为初值为 $-2\delta^{p/2}$ 的局部鞅。先在时间及空间有界区域停止，代入上述切线下界，再令截断区域扩大，用 Fatou 引理处理范数项，以 $(\delta+\tau)^{p/2}$ 支配时间项，最后令 $\delta\downarrow0$ 即得普遍上界。

对于固定的网格 $1$ 耦合及 $0<r<a$，取
$$
\tau_{r,\delta}=\inf\{t\ge0:|X_t^1|+|X_t^2|\ge r\sqrt{\delta+t}\},
\qquad \delta>r^{-2}.
$$
与二维一阶矩同理，首出前归一化的两项之和至多为 $h_p(r)-1<0$，故
$$
\mathbb E(\delta+\tau_{r,\delta})^{p/2}
\le \frac{2\delta^{p/2}}{1-h_p(r)}.
$$
触界时 $\|X_{\tau_{r,\delta}}\|_\infty\ge(r-\delta^{-1/2})\sqrt{\delta+\tau_{r,\delta}}$。先令 $\delta\to\infty$，再令 $r\uparrow a$ 即得下界。$\square$

### 高维分组下界

设 $n\ge2$，$m=\lfloor n/2\rfloor$，$\ell=n-2m$。取 $m$ 个独立的上述二维耦合，若 $\ell=1$ 则另加一个独立标准布朗运动。取指数 $p,q\in(0,2)$，满足 $mp+\ell q=1$。定义 $a_{1,q}$ 为 $h_q$ 的唯一正零点。当 $\ell=0$ 时忽略 $q$ 及以下含 $a_{1,q}$ 的限制。则
$$
K_n^{\mathrm{all}}\ge
\min\{a_{2,p},a_{1,q}\}.
$$
事实上，取 $r$ 小于右侧，$\delta>r^{-2}$，令所有组分别按各自的 $\ell_1$ 范数首次达到 $r\sqrt{\delta+t}$ 的规则停止，单坐标组的规则为绝对值达到同一边界。以上证明给出每个二维组停时 $\tau_j$ 的 $p/2$ 阶矩有限，单坐标组 $\sigma$ 的 $q/2$ 阶矩有限也由同一局部鞅论证得到。取 $\rho$ 为最早停时。由独立性及
$$
\sqrt\rho\le\bigg(\prod_{j=1}^m\tau_j^{p/2}\bigg)\sigma^{\ell q/2},
$$
得 $\mathbb E\sqrt\rho<\infty$。触界组保证 $\|X_\rho\|_\infty\ge (r-\delta^{-1/2})\sqrt{\delta+\rho}$，结论随之成立。

特别地，对偶数 $n$ 取 $p=2/n$，得 $K_n^{\mathrm{all}}\ge a_{2,2/n}>c_n$。严格性来自对固定 $x>0$，$(h_p(x)+1)/p$ 随 $p\in(0,2)$ 严格递减，因为级数的第 $k$ 个正项除以 $p$ 后含因子 $\prod_{j=1}^{k-1}(j-p/2)$，其余因子与 $p$ 无关。因此 $h_{2/n}(c_n)+1<2(h_{1/n}(c_n)+1)=2$。奇数 $n\ge3$ 从 $p=2/n,q=1/n$ 开始，稍微增加 $p$ 并相应减少 $q$，则由连续性仍有 $a_{2,p}>c_n$，而 $a_{1,q}>c_n$ 由 $h_q(c_n)<0$ 得出。这里 $h_q(x)$ 对指数的严格递增性在零点附近也可直接由方程比较得到。具体地，令 $f_s=-h_s$，则
$$
\big[e^{-x^2/2}(f_q'f_{1/n}-f_q f_{1/n}')\big]'=(1/n-q)e^{-x^2/2}f_q f_{1/n}.
$$
若 $f_q$ 的首零点不超过 $c_n$，积分到该点右侧积分严格为正，左侧却非正，矛盾。
