# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bojić’s question on local unipotent orders for three distinct offsets on a cycle

## Original statement

    Does the following local valuation and order formula hold for every cyclic three-term rule with distinct offsets and every primary factor specified below?
    
    Write $G=X^a+X^b+X^c$ and let $g$ be its class in $R=\mathbb F_2[X]/(f^{2^m})$. There is a unique semisimple part $u$ of $g$ in $R$. For every polynomial $v\in\mathbb F_2[X]$ with $g=u(1+[v])$, where $[v]$ is the class of $v$ in $R$, the following holds for every $j\in\mathbb N$.
    
    $$
    j\le \min(r,2^m)
    \quad\Longleftrightarrow\quad j\le 2^m\ \text{and}\ f^j\mid v.
    $$
    
    The multiplicative order of $1+[v]$ is
    
    $$
    \min\{2^k\mid k\in\mathbb N,\ 2^m\le r\,2^k\}.
    $$
    
    To specify $r$, let $s$ be the largest power of two dividing all three offsets, and let $\zeta$ be the class of $X$ in $\mathbb F_2[X]/(f)$. Divide each offset by $s$. If one or three of the resulting offsets are odd, set $r=s$. If exactly two are odd, write them as $A<D$ and write $E$ for the even offset. Set $d=2^{\nu_2(D-A)}$. When $E>0$, set $b_0=2^{\nu_2(E)}$, where $\nu_2(t)$ for $t>0$ is the exponent of two in $t$.
    
    $$
    r=
    \begin{cases}
    s, & \zeta^{D-A}\ne 1,\\
    sd, & \zeta^{D-A}=1,\ E=0,\\
    s\min(d,b_0), & \zeta^{D-A}=1,\ E>0,\ d\ne b_0,\\
    sd, & \zeta^{D-A}=1,\ E>0,\ d=b_0,\ \zeta^A\ne\zeta^E,\\
    s(d+1), & \zeta^{D-A}=1,\ E>0,\ d=b_0,\ \zeta^A=\zeta^E.
    \end{cases}
    $$

## Source or original work

    Ana Bojić. Semisimple–Unipotent Decomposition and the Exact Order of a Linear Cellular Automaton over F₂. arXiv:2611.33216v1 (23 November 2026). DOI 10.48550/arXiv.2611.33216. §11, p. 33, first open direction, cyclic-graph clause beginning “which of its structural features (the valuation argument of Lemma 8.10, in particular) extend to other F₂-linear three-term rules on Cₙ”.

## Definitions and assumptions

    Let $q,m\in\mathbb N$ with $q$ odd, and put $N=2^m q$. The three offsets $a,b,c$ are pairwise distinct elements of $\{0,\ldots,N-1\}$. Let $f\in\mathbb F_2[X]$ be monic and irreducible, with $f\mid X^q-1$ and $f\nmid G$. Thus $g$ is a unit in the primary quotient $R$. A semisimple part of $g$ is a unit $u\in R$ of odd multiplicative order such that $g=u(1+\nu)$ for a nilpotent $\nu$ in the kernel of reduction $R\to\mathbb F_2[X]/(f)$.

## Source attribution

Authors: Ana Bojić

Location: §11, p. 33, first open direction, cyclic-graph clause beginning “which of its structural features (the valuation argument of Lemma 8.10, in particular) extend to other F₂-linear three-term rules on Cₙ”.

Ana Bojić established the local decomposition in Theorem 8.8, the Rule 150 valuation in Lemma 8.10, and the Rule 150 order formulas in Theorems 8.11 and 8.12. The explicit degree formula for three distinct cyclic offsets is the formulation in the cited TrureTuring development.

Previous manuscript commit: `2200f37aa318b1adda1eb2bd7de8f6b13b1c5bfa`

## 中文题面

对于下述循环图上任意三个不同偏移的三项规则及每个满足条件的主因子，以下局部赋值和阶的公式是否成立？

记 $G=X^a+X^b+X^c$，令 $g$ 为它在 $R=\mathbb F_2[X]/(f^{2^m})$ 中的像。$g$ 在 $R$ 中有唯一的半单部分 $u$。对每个满足 $g=u(1+[v])$ 的多项式 $v\in\mathbb F_2[X]$，其中 $[v]$ 表示 $v$ 在 $R$ 中的像，下式对每个 $j\in\mathbb N$ 成立。

$$
j\le \min(r,2^m)
\quad\Longleftrightarrow\quad j\le 2^m\ \land\ f^j\mid v.
$$

$1+[v]$ 的乘法阶为

$$
\min\{2^k\mid k\in\mathbb N,\ 2^m\le r\,2^k\}.
$$

令 $s$ 为同时整除三个偏移的最大二次幂，令 $\zeta$ 为 $X$ 在 $\mathbb F_2[X]/(f)$ 中的像。将每个偏移除以 $s$。若所得偏移中有一个或三个奇数，令 $r=s$。若恰有两个奇数，记为 $A<D$，并将偶数偏移记为 $E$。设 $d=2^{\nu_2(D-A)}$。当 $E>0$ 时，设 $b_0=2^{\nu_2(E)}$，其中 $\nu_2(t)$ 表示正整数 $t$ 的因数 $2$ 的指数。

$$
r=
\begin{cases}
s, & \zeta^{D-A}\ne 1,\\
sd, & \zeta^{D-A}=1,\ E=0,\\
s\min(d,b_0), & \zeta^{D-A}=1,\ E>0,\ d\ne b_0,\\
sd, & \zeta^{D-A}=1,\ E>0,\ d=b_0,\ \zeta^A\ne\zeta^E,\\
s(d+1), & \zeta^{D-A}=1,\ E>0,\ d=b_0,\ \zeta^A=\zeta^E.
\end{cases}
$$
