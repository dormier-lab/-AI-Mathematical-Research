**AI-REVIEWED · 候选稿**　数学核心已由不同 AI 角色复核，未核定查新或经人工验收。本文 $h$ 与本目录 asymptotic.md 的 $H$ 相反。

# 003 候选研究稿 · 二维布朗运动最大坐标的最优停时常数

## 原题、假设与查新

Nicholas J. A. Harvey、Christopher Liaw、Victor S. Portella, [On the expected ℓ∞-norm of high-dimensional martingales](https://doi.org/10.1016/j.spa.2025.104575), *Stochastic Processes and their Applications* **183** (2025), 104575。[作者稿](https://www.cs.ubc.ca/~victorsp/hdmartingales.pdf) 2024-05-02 版第 1 页式 (1)，第 2 页明确将确定精确常数列为开放问题，未单另编号。相关的离散逆热猜想在该稿第 13 页，编号 Conjecture 5.7。[期刊摘要和引言](https://www.sciencedirect.com/science/article/abs/pii/S030441492500016X)也明确保留这两个问题。

令 $X=(X^1,\ldots,X^n)$，每个坐标都是相对同一满足通常条件的滤过、从零出发的标准布朗运动。定义
$$
K(X)=\sup_{0<\mathbb E\sqrt{\tau}<\infty}
\frac{\mathbb E\|X_\tau\|_\infty}{\mathbb E\sqrt{\tau}},
$$
其中 $\tau$ 是相对该滤过的停时。原文式 (1) 只显式对停时取上确界，第 4 节下界则选取独立布朗运动。必须分开两个问题。

- $K_n^{\rm ind}$ 取标准 $n$ 维布朗运动及其通常增广自然滤过。
- $K_n^{\rm all}=\sup_X K(X)$ 还允许所有共适应布朗耦合。若所有坐标始终相同，$K(X)=K_1$，所以独立下界不能对任意固定耦合声称成立。

记 $M(a,b,z)={}_1F_1(a;b;z)$，$M_0(z)=M(-1/2,1/2,z)$。设 $c=c_n$ 是 $M(-1/(2n),1/2,c^2/2)=0$ 的最小正根，$a_n$ 由 $M_0(a_n^2/2)=1-n$ 定义。原文式 (2)、第 4 节 Theorem 4.1 对应
$$
c_n\le K_n^{\rm ind}\le K_n^{\rm all}\le a_n.
$$
主选题为确定 $K_2^{\rm ind}$，并比较 $K_2^{\rm all}$。本稿给出两边严格改进的候选证明。独立情形精确值尚未得到。共适应版本见同目录 coadapted.md 中后续的精确值论证。

截至本次 2026-12-13 检索，按论文标题、作者、Conjecture 5.7、asymmetric backwards-heat、stopped Brownian infinity norm、Kummer sub-Gaussian、optimal stopping square-root boundary 等关键词查询公开网页与 arXiv 全文索引，未找到确定上述二维常数、以下具体界或明确处理该猜想的论文。已对比 [Harvey 等的两专家问题](https://arxiv.org/abs/2002.08994)，那里的标量绝对值对应 $K_1$。2026 年 [Cai 等](https://arxiv.org/html/2609.27206v1) Theorem 1.1 处理多专家离散对抗遗憾的渐近主项，其 §1.3 的参考文献 [32] 明确引用 HLP 的离散鞅上界；核对全文未见解答上述两个问题。另一个容易混淆的 [Schachermayer–Stebegg](https://arxiv.org/abs/1507.07699) 方向是路径运行极大与时间的 BDG 不等式。未检出不等于已证明新颖性，需补充 MathSciNet、zbMATH、引用链和作者最新稿核对。

## 结果一 · 严格改进临界立方体下界

设 $n\ge2$。独立情形取 $v=2$，允许共适应耦合时取 $v=4$。令 $b=v/(2c)$。相应的 $K$ 满足
$$
K\ge c+
\frac{c b^2}{12v(1+b^2/(2v))}
\left(1-\exp\left\{-\frac{(n-1)b^2}{2n}\right\}\right)>c. \tag{A}
$$

### 证明

写 $f(x)=M(-1/(2n),1/2,x^2/2)$。Kummer 方程或幂级数给出
$$
f''-xf'=-f/n,\qquad f(0)=1,\quad f'(0)=0,\quad f(\pm c)=0.
$$
在 $0<x<c$ 上，$(e^{-x^2/2}f')'=-e^{-x^2/2}f/n<0$，故 $0<f\le1$。

先运行独立布朗运动 $B$ 到 $t=1$。以条件概率 $\prod_i f(B^i_1)\mathbf1_{\{|B^i_1|<c\}}$ 接受，拒绝即停。随机化可由标准正态变量 $2B^1_{1/2}-B^1_1$ 的分布函数值实现，它与 $B_1$ 及之后增量独立。接受概率 $p_0>0$。接受后
$$
Y_s=e^{-s/2}B_{e^s},\quad s\ge0
$$
各坐标为独立的 Ornstein–Uhlenbeck 过程，生成元 $\mathcal L=(\partial_{xx}-x\partial_x)/2$，初始密度 $\nu(dx)\propto f(x)e^{-x^2/2}\mathbf1_{|x|<c}\,dx$。

一维过程出 $(-c,c)$ 时杀死，记其半群为 $P_s^D$。相对标准高斯测度它对称，因为平稳 OU 的协方差 $e^{-|u-v|/2}$ 在时间反演下不变，留在区间内的事件也不变。对 $e^{s/(2n)}f(Y_s)$ 在首出前应用伊藤公式，有界时间停止后取期望得 $P_s^D f=e^{-s/(2n)}f$。由对称性 $\nu P_s^D=e^{-s/(2n)}\nu$。故每个寿命服从 $\mathrm{Exp}(1/(2n))$，给定尚存则仍服从 $\nu$。

最早的寿命 $L$ 服从 $\mathrm{Exp}(1/2)$。条件于最早出界的坐标及其寿命 $s$，其余坐标在该时刻仍独立同分布为 $\nu$，因为其他独立路径只受各自寿命大于 $s$ 的限制。并列首出概率为零。给定 $T>0$，若 $L>T$ 则在 $e^T$ 时停。给定接受，未首出的分母贡献 $e^{T/2}\Pr(L>T)=1$，而首出时刻 $\theta=e^L$ 在 $L\le T$ 上满足
$$
\mathbb E[\sqrt\theta\,\mathbf1_{L\le T}\mid\text{接受}]=T/2.
$$

在 $L\le T$ 时选择首出坐标与绝对值次大的坐标，固定各自在 $\theta$ 的符号乘到其整个后续过程上。二者当前有符号值分别为 $c\sqrt\theta$ 与 $(c-D)\sqrt\theta$，其中 $D\in[0,c]$ 为归一化间距。若 $D\ge b$，立即停。若 $D<b$，等有符号差首次触到 $\pm b\sqrt\theta$ 才停。独立时差的方差率为 $2$。共适应情形在 $\theta$ 后让有符号坐标使用同一新布朗增量、符号相反，故方差率为 $4$。可从原独立驱动的一个坐标取该增量，其他坐标保持不变。每个变换后坐标仍是连续局部鞅，二次变差为 $t$，由 Lévy 刻画是相对于原滤过的标准布朗运动。

记最终停时为 $\rho$。条件于 $\mathcal F_\theta$，区间退出时间的均值为 $\theta(b^2-D^2)_+/v$，由差的平方减去方差时钟的鞅先有界截断再取极限即得。这也保证两有符号值的和在停止时条件均值不变，因被停增量二阶矩有界。用 $\max(u,w)=(u+w+|u-w|)/2$ 及平方根凹性得到
$$
\begin{aligned}
\mathbb E_\theta\|X_\rho\|_\infty&\ge\sqrt\theta(c+(b-D)_+/2),\\
\mathbb E_\theta\sqrt\rho&\le\sqrt\theta(1+(b^2-D^2)_+/(2v)).
\end{aligned}
$$
特别地对每个有限 $T$，停时满足要求。第一式减去 $c$ 倍第二式，净增至少 $\sqrt\theta\,c(b-D)_+^2/(2v)$。拒绝及 $L>T$ 在净增中合计下界为 $-c$，分母总计不超过 $1+p_0(T/2)(1+b^2/(2v))$。$D$ 在接受、首出时的条件分布与 $L$ 无关。令 $T\to\infty$ 后得到
$$
K\ge c +\frac{c\,\mathbb E (b-D)_+^2}{2v(1+b^2/(2v))}.
$$

设 $F$ 是 $\nu$ 下绝对值的分布函数。将 $f$ 的方程积分两次，第一次从 $0$ 积到 $u$，第二次从 $x$ 积到 $c$，得
$$
F'(x)=\frac1n\int_x^c e^{(u^2-x^2)/2}F(u)\,du\ge\frac{c-x}{n}F(x),\qquad 0<x<c.
$$
于是 $\Pr(D\le s)=1-F(c-s)^{n-1}\ge1-e^{-(n-1)s^2/(2n)}$ 对 $0\le s\le c$ 成立，$s>c$ 时左端为 $1$。令 $q=(n-1)/(2n)$。由 $1-e^{-qz}$ 对 $z$ 的凹性，
$$
\mathbb E(b-D)_+^2=2\int_0^b(b-s)\Pr(D\le s)\,ds
\ge \frac{2(1-e^{-q b^2})}{b^2}\int_0^b (b-s)s^2\,ds
=\frac{b^2}{6}(1-e^{-q b^2}).
$$
代回即得 (A)。

## 结果二 · 独立二维上界也严格改进

记 $a=a_2$，$h(x)=-M_0(x^2/2)$，$\eta=1/h'(a)$，$w=a^4+8a^2-32$，$d=4a^3+16a$。则
$$
K_2^{\rm ind}\le a-\frac{\eta w^2}{2d^2}<a. \tag{B}
$$

### 证明

$h(0)=-1$，$h(a)=1$，$h''(x)=e^{x^2/2}\ge1$，且 $h''-xh'+h=0$。有 $43/25<a<2$。上端由 $h(2)>1$ 直接得出。下端令 $r=43/25$，$u_k=r^{2k+2}/(2^k k!(2k+1)(2k+2))$，则 $h(r)+1=\sum_{k\ge0}u_k$，$k\ge6$ 时相邻比小于 $1/4$，前六项加 $4u_6/3$ 小于 $1.99$，均能以有理数核对。故 $w>0$ 且 $8-2a^2>0$。

定义 $W(x,y)=(x^2-y^2)^2+8(x^2+y^2)-32$ 和 $\mathcal A=\Delta-(x,y)\cdot\nabla+1$。直接计算
$$
\mathcal A W=-3(x^2-y^2)^2\le0,\qquad \mathcal A(h(x)+h(y))=0.
$$
按绝对值排序可设 $x\ge y\ge0$。强凸性给出
$$
\eta(h(x)+h(y))\ge x-a+\frac{\eta}{2}((x-a)^2+y^2).
$$
平方的切线下界 $(x^2-y^2)^2\ge 2a^2(x^2-y^2)-a^4$ 再对 $x^2$ 取在 $a$ 处切线得 $W\ge w+d(x-a)+(8-2a^2)y^2$。取 $\epsilon=\eta w/d^2>0$。配方得到
$$
U(x,y)=\eta(h(x)+h(y))+\epsilon W(x,y)
\ge \|(x,y)\|_\infty-a+\eta w^2/(2d^2).
$$
对任意 $\delta>0$，$\sqrt{t+\delta}\,U(B_t/\sqrt{t+\delta})$ 的漂移为 $\mathcal A U/(2\sqrt{t+\delta})\le0$。将任给停时与整数 $m$ 和首出半径 $m$ 的时刻取最小，停止过程在紧集内可用伊藤公式取期望。初值 $\sqrt\delta(-2\eta-32\epsilon)<0$。先用逐点下界，再令 $m\to\infty$，范数用 Fatou，时间项由 $\sqrt\tau+\sqrt\delta$ 控制。最后令 $\delta\downarrow0$ 即得 (B)。本证明用到零交叉变差，故未推出全部耦合的严格上界。

## 结果三 · 作者稿 Conjecture 5.7 及其逆命题

设 $H(t,x)=\sqrt t\,M_0(x^2/(2t))$，$t>0$，另定 $H(0,0)=0$。任给实随机变量 $Y$ 与 $v\ge0$，以下等价。

1. 所有实数 $u$ 满足 $\mathbb E e^{uY}\le e^{vu^2/2}$。
2. 所有 $t>0,x\in\mathbb R$ 满足 $\mathbb E H(t+v,x+Y)\ge H(t,x)$。

事实上
$$
H(t,x)=\sqrt{2/\pi}\int_0^\infty \frac{1-e^{-tu^2/2}\cosh(ux)}{u^2}\,du.
$$
在 $x=0$ 分部积分得 $\sqrt t$，一阶导为零，二阶导为 $-e^{x^2/(2t)}/\sqrt t$，与左边一致。将积分拆成 $H(t,0)$ 减去含 $\cosh(ux)-1$ 的非负积分，再用 Tonelli 和指数矩界即可得 1 推出 2，且 $t=0,x=0$ 也成立。

反之，记 $J(t,x)=\sqrt t-H(t,x)\ge0$。由
$$
J(1,r)=\int_0^{|r|}(|r|-s)e^{s^2/2}ds\sim e^{r^2/2}/r^2
$$
得对固定 $\lambda\ne0,y\in\mathbb R$，
$$
\frac{J(t+v,\lambda t+y)}{J(t,\lambda t)}
\longrightarrow e^{\lambda y-\lambda^2v/2}.
$$
渐近式可由换元 $z=|r|(|r|-s)$ 后以 $ze^{-z/2}$ 支配得到。条件 2 给出比值对 $Y$ 的期望不大于 $1+(\sqrt{t+v}-\sqrt t)/J(t,\lambda t)$，其极限为 $1$。Fatou 引理即得 1。

取 $q\in[0,2]$，$z\in[0,1)$，$w\in\mathbb R$，$Y$ 以概率 $1-q/2,q/2$ 分别取 $zq,z(q-2)$，均值为零，支撑长至多 $2z$。Hoeffding 引理给出 $v=z^2$，再取 $t=1-z^2,x=w$ 正是作者稿 Conjecture 5.7。该引理也可直接由对数矩母函数二阶导等于指数倾斜分布的方差、至多 $z^2$，积分两次得出。作者稿势函数 $\phi=-H$，故对应超鞅方向正确。

离散推论。令 $S_0=0$，各坐标增量条件矩母函数由相同可预测 $v_k\ge0$ 控制，记 $V_m=\sum_{k\le m}v_k$，假设所有固定 $m$ 有 $\mathbb E\sqrt{V_m}<\infty$。则任意几乎处处有限且 $\mathbb E\sqrt{V_\tau}<\infty$ 的离散停时满足
$$
\mathbb E\|S_\tau\|_\infty\le a_n\mathbb E\sqrt{V_\tau}.
$$
的确，先用 $\delta+V_m$，将条件版本的 2 逐坐标相加取负，得超鞅，其负部由 $n\sqrt{\delta+V_m}$ 控制，正部由条件不等式递推可积。排序后利用 $h(a_n)=n-1$、$h(0)=-1$ 及 $h$ 的凸性可知 $\sum_i h(x_i)/h'(a_n)\ge\|x\|_\infty-a_n$。停止于 $\tau\wedge m$，再与 (B) 末段一样取极限即可。坐标允许条件相关，$v_k=1$ 包含每步各坐标条件支撑于可预测的任意长度 $2$ 区间且条件均值为零。

## 复算与后续

在仓库根目录执行 Python 标准库脚本。

~~~sh
python3 experiments/003-probability/check_bounds.py
~~~

脚本用有理数区间截断级数验证 $c_2,a_2$ 所在的长度 $10^{-14}$ 的区间及 (B) 符号。以下小数用于说明公式量级，代入与指数计算用普通双精度，严格结论为 (A)、(B)。

| 常数 | 原下界 | (A) 下界 | 上界 |
|---|---:|---:|---:|
| $K_2^{\rm ind}$ | 1.64380019 | 1.64585048 | 1.72367142，由 (B) |
| $K_2^{\rm all}$ | 1.64380019 | 1.65703295 | 1.72369593，原上界 |

单凭本文件的两个区间不能断定严格不同。后续的 coadapted.md 结合本文件的 (B) 可推出严格不同。下一步可保留 (A) 中 $D$ 的精确密度并优化等待阈值，或对 (B) 中 $W$ 改用高次偶对称多项式，寻找使 $\mathcal A W\le0$ 且同时增大四个接触点处余量的可验证证书。全耦合需要额外处理 $2|\partial_{xy}W|$，当前四次多项式在 $x=y\ne0$ 处直接失败。主要开放目标仍是独立情形的精确常数和最优边界，Conjecture 5.7 有上述候选短证明。
