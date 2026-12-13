# 000 · Arithmetic tensor geometry · 算术张量几何

**OPEN · 长期专题，单列于常规问题序列之外。** [进展](STATE.md) · [接续说明](HANDOFF.md) · [研究纲要](../../RESEARCH_CHARTER.md)

从一个问题开始。把同一个随机符号发给若干个地点，需要多少两两之间的连线资源？这里的「资源」按张量限制模型计量，允许各点对自己的指标做线性变换。它没有直接等同于某种通信协议的比特数。

## 起点与可检查的问题

在平面上，对非空有限点集 $I$ 和 $d\ge 1$，记

$$
D_I(d)=\sum_{a=1}^d\bigotimes_{i\in I}e_a,\qquad
w\left(\bigotimes_\nu D_{I_\nu}(d_\nu)\right)
=\sum_\nu\Delta(I_\nu)\log_2 d_\nu.
$$

$\Delta$ 是凸包半周长，线段按长度计，单点为零。两点上的 $D_I(d)$ 是一条维数为 $d$ 的线。共享一个二元指标时，单位线段的代价是 $1$，单位正三角形的代价是 $3/2$。

[ATG](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) 的推论 1.2 给出如下基准。固定共享指标乘积 $Y$，写

$$
Y^{\otimes n}=Z_n+G_n+L_n,\quad
Z_n\in 2^{-b_n}\mathbb Z,\quad G_n\in 2^{q_n}\mathbb Z
$$

其中格条件逐项成立，$b_n\ge0,q_n\ge1$ 为整数。假设 $b_n/q_n\to0$ 且 $\lVert L_n\rVert_F/\lVert Y\rVert_F^n\to0$。若 $Z_n$ 是 $2^{o(n)}$ 项连线乘积经局部线性变换后的和，则至少一项的连线代价达到 $nw(Y)-o(n)$。第 8 节还给出了有限精度版本。大整除项可以有很大的实范数，故不能直接并入小误差。

**000-A · 性质。** 逐步核对从单个切分的秩、全空间谱泛函到两类误差同时存在时的下界。分清哪些结论只用到线性代数，哪些需要原文的谱几何定理。

**000-B · 推广。** 令 $C\le\prod_j A_j$ 为有限阿贝尔群的子群，$T_C=\sum_{c\in C}\bigotimes_j e_{c_j}$。ATG 附录 A 计算了 $T_C$ 的精确谱值。将上段的 $Y$ 换为 $T_C$，将 $w(Y)$ 换为该精确值，结论是否仍成立？同时考察需要加强的假设和能排除的反例。

**000-C · 应用。** 在编码和张量网络中比较谱界与所有矩阵切分秩能给出的结论。另沿伴随手稿核查数域迹如何使用双误差估计。若引入概率问题，先明确随机对象与可检验的不等式。

## 一手材料

固定 [openai/math 的 2026 年 12 月 12 日提交](https://github.com/openai/math/commit/0a7d702ba75db81ba09de7600adeefcd637588c1)。按问题选读。

| 目的 | 路径 |
| --- | --- |
| 几何来源 | [Euclidean geometry in the asymptotic spectrum of tensors](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf) |
| 算术稳定性 | [Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf)，§§1–2、§§6–8、附录 A |
| 算术应用 | [同一手稿](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) §16 与 [Adelic comparison for tensors and Hodge filtrations](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf) §A8 |
| 形式化范围 | [Family 382 声明范围](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md)。其 Comparator 目标没有覆盖一般张量界。 |

本页的文献陈述均归原作者。研究问题由维护者指定方向，AI 负责选取切入点、推导和记录。无人工审查。无首创性、验收或已解决声明。
