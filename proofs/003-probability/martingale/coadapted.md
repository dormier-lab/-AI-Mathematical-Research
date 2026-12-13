**AI-REVIEWED · 候选稿**　已由另一名 AI 审稿，仍需人工校核。

## 二维共适应耦合的精确常数

设 $h(x)=-M_0(x^2/2)$，$a=a_2$ 是 $h(a)=1$ 的唯一正根。在共同滤过下每个坐标都是标准布朗运动、允许选择耦合的情形，有
$$
K_2^{\mathrm{all}}=a_2.
$$
结合独立情形的严格上界 (B)，可得 $K_2^{\mathrm{ind}}<K_2^{\mathrm{all}}$。

**证明。** 由 Harvey、Liaw 与 Portella 作者稿 Corollary 2.5，$K_2^{\mathrm{all}}\le a$。以下给出逼近 $a$ 的耦合与停时。选定 $0<\varepsilon<r<a$。

用一维标准布朗运动 $W$ 及其通常增广自然滤过，从 $U_0=V_0=0$ 出发。在第 $k$ 轮开始时 $|U|=|V|=k\varepsilon$，$k=0,1,\ldots$。每轮分两段进行。

1. 冻结 $V$，令 $dU=dW$，直到 $|U|=(k+1)\varepsilon$。
2. 冻结 $U$，令 $dV=dW$，直到 $|V|=(k+1)\varepsilon$。

各段终点递归地定义为停时，强马尔可夫性与有界区间的布朗退出性质保证每段几乎处处有限。每段中 $W$ 的首尾位移绝对值至少是 $\varepsilon$。若无穷多段在有限时间内完成，将与布朗路径在紧区间上的一致连续性矛盾。故此构造定义于全部有限时间。记 $I$ 为第一类时间段的指示过程，各段取左开右闭使其可预测，于是
$$
U_t=\int_0^t I_s\,dW_s,\qquad V_t=\int_0^t(1-I_s)\,dW_s.
$$
令 $X^1=U+V=W$ 及 $X^2=U-V=\int_0^\cdot(2I_s-1)\,dW_s$。由 Lévy 刻画，$X^2$ 也是相对于同一滤过的标准布朗运动。事实上，$X$ 的自然滤过已经包含驱动过程 $W$。

关键的几何恒等式为
$$
|X^1|+|X^2|=2\max(|U|,|V|),\qquad
\|X\|_\infty=|U|+|V|.
$$
取
$$
\tau=\inf\{t\ge0:\ |X_t^1|+|X_t^2|\ge r\sqrt{1+t}\}.
$$
在每轮第二段，$\max(|U|,|V|)=(k+1)\varepsilon$ 保持常数，边界严格递增，故有限的首次触界只能落在第一段，允许取其终点。在第一段触界时 $|V|=k\varepsilon$，且 $k\varepsilon\le|U|\le(k+1)\varepsilon$。因此在 $\{\tau<\infty\}$ 上，
$$
\|X_\tau\|_\infty
\ge r\sqrt{1+\tau}-\varepsilon
\ge (r-\varepsilon)\sqrt{1+\tau}.
$$

下面验证停时的可积性。令
$$
N_t=\sqrt{1+t}\bigg[
 h\bigg(\frac{X_t^1}{\sqrt{1+t}}\bigg)
 +h\bigg(\frac{X_t^2}{\sqrt{1+t}}\bigg)\bigg].
$$
因为 $h''(x)-xh'(x)+h(x)=0$，逐坐标应用伊藤公式得 $N$ 为局部鞅，$N_0=-2$。它的两个加项各只涉及一个坐标，交叉变差不出现在漂移中。对 $s\le\tau$，写 $p=|X_s^1|/\sqrt{1+s}$、$q=|X_s^2|/\sqrt{1+s}$，则 $p+q\le r$。由 $h$ 偶、凸且在非负半轴上递增，
$$
h(p)+h(q)\le h(p+q)+h(0)\le h(r)-1<0.
$$
对每个确定的 $m>0$，$N$ 停在 $\tau\wedge m$ 前有界，故
$$
-2=\mathbb E N_{\tau\wedge m}
\le -(1-h(r))\mathbb E\sqrt{1+\tau\wedge m}.
$$
单调收敛给出 $\mathbb E\sqrt{1+\tau}\le 2/(1-h(r))<\infty$。特别地 $\tau$ 几乎处处有限，由初值与连续性还知 $\tau>0$。因此
$$
\frac{\mathbb E\|X_\tau\|_\infty}{\mathbb E\sqrt\tau}
\ge r-\varepsilon.
$$
先令 $\varepsilon\downarrow0$，再令 $r\uparrow a$，即得所求。此处确定了上确界，无需在临界边界 $r=a$ 上主张存在可积停时。$\square$


### 补注　固定一个耦合

固定 $\varepsilon=1$ 的网格过程，将边界改成 $r\sqrt{\delta+t}$，其中 $\delta$ 充分大。同一证明给出 $\mathbb E\sqrt{\delta+\tau}\le2\sqrt\delta/(1-h(r))$。触界时收益至少 $(r-1/\sqrt\delta)\sqrt{\delta+\tau}$。先令 $\delta\to\infty$ 再令 $r\uparrow a$，便在同一耦合下得到 $K(X)=a$。这并未给出恰好取等的可积停时。

相关方法查新线索为 Mandelbaum、Shepp、Vanderbei (1990), [Optimal Switching Between a Pair of Brownian Motions](https://faculty.wharton.upenn.edu/wp-content/uploads/2012/04/Pair-of-brownian-motions.pdf)。须继续核对切换模型和移动边界的已有工作。
