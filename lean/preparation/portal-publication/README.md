# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Beluhov’s Conjecture 4(b) on positive-coefficient bases of Gale–Robinson invariant kernels

## Original statement

    Let $t=(n_1,n_2,n_3)$ be a proper Gale–Robinson type, so that the three entries are pairwise distinct positive integers with $\gcd(n_1,n_2,n_3)=1$. Put $n=n_1+n_2+n_3$ and let $K=\mathbb{Q}(\alpha_1,\alpha_2,\alpha_3)$ be the rational function field in the three independent indeterminates $\alpha_1,\alpha_2,\alpha_3$. In $K[x_0,\ldots,x_{n-1}]$, set
    $$
    Q_t=\alpha_1x_{n_1}x_{n_2+n_3}+\alpha_2x_{n_2}x_{n_3+n_1}+\alpha_3x_{n_3}x_{n_1+n_2}.
    $$
    Let $\Upsilon^{\boxtimes}$ be the $K$-span of the monomials $x_0^{d_0}\cdots x_{n-1}^{d_{n-1}}$ with nonnegative exponents satisfying
    $$
    \sum_{i=0}^{n-1}d_i=n,\qquad \sum_{i=0}^{n-1}i\,d_i=\frac{n(n-1)}{2}.
    $$
    If $n$ is odd, also require
    $$
    \sum_{\substack{0\le i<n\\i\text{ even}}}d_i=\frac{n+1}{2},\qquad
    \sum_{\substack{0\le i<n\\i\text{ odd}}}d_i=\frac{n-1}{2}.
    $$
    These are the monomial constraints from the parity-dependent gauge space $E$. Define the linear map on $\Upsilon^{\boxtimes}$ by
    $$
    \phi_t(\Phi)=x_0^{n-2}Q_t\,\Phi(x_0,\ldots,x_{n-1})
    -\Phi(x_0x_1,\ldots,x_0x_{n-1},Q_t),
    \qquad \Omega_t^{\boxtimes}=\ker\phi_t.
    $$
    For every proper type $t$, does $\Omega_t^{\boxtimes}$ have a $K$-basis whose elements lie in $\mathbb{Z}[\alpha_1,\alpha_2,\alpha_3,x_0,\ldots,x_{n-1}]$ and have strictly positive coefficients on all monomials that occur, after expansion in both sets of indeterminates?

## Source or original work

    Nikolai Beluhov, Diamond Determinants and Somos Sequences, arXiv:2602.24239v2 (17 June 2026). §10, Conjecture 4(b), printed and PDF p. 24.

## Definitions and assumptions

    Use the gauge space $E$ from §2, whose weights depend only on the parity of $n$. The span, kernel and basis are taken over $K$ with the three recurrence parameters left formal. The conjecture places no prescribed size on the basis.

## Source attribution

Authors: Nikolai Beluhov

Location: arXiv:2602.24239v2, §10, Conjecture 4(b), printed and PDF p. 24.

Beluhov reports bases with coefficients in $\{1,2\}$ for all proper types of orders $3\le n\le 9$ on p. 25. The same page cites Carroll and Speyer (reference [3]) for positivity of the numerators of Gale–Robinson master sequence terms, a motivation for the conjecture.

Previous manuscript commit: `7eb3b32470ab4f086bc2bd2dcf76a28033344d21`

## 中文题面

设 $t=(n_1,n_2,n_3)$ 为适当的 Gale–Robinson 类型，即三项均为正整数、两两不同，且 $\gcd(n_1,n_2,n_3)=1$。令 $n=n_1+n_2+n_3$，取三个代数独立的未定元 $\alpha_1,\alpha_2,\alpha_3$，并令 $K=\mathbb{Q}(\alpha_1,\alpha_2,\alpha_3)$。在 $K[x_0,\ldots,x_{n-1}]$ 中令
$$
Q_t=\alpha_1x_{n_1}x_{n_2+n_3}+\alpha_2x_{n_2}x_{n_3+n_1}+\alpha_3x_{n_3}x_{n_1+n_2}.
$$
令 $\Upsilon^{\boxtimes}$ 为下列单项式 $x_0^{d_0}\cdots x_{n-1}^{d_{n-1}}$ 在 $K$ 上张成的子空间，其中指数为非负整数且满足
$$
\sum_{i=0}^{n-1}d_i=n,\qquad \sum_{i=0}^{n-1}i\,d_i=\frac{n(n-1)}{2}.
$$
当 $n$ 为奇数时，还要求
$$
\sum_{\substack{0\le i<n\\i\text{ 为偶数}}}d_i=\frac{n+1}{2},\qquad
\sum_{\substack{0\le i<n\\i\text{ 为奇数}}}d_i=\frac{n-1}{2}.
$$
这些单项式条件来自仅依赖于阶数奇偶性的规范变换空间 $E$。在 $\Upsilon^{\boxtimes}$ 上定义线性映射
$$
\phi_t(\Phi)=x_0^{n-2}Q_t\,\Phi(x_0,\ldots,x_{n-1})
-\Phi(x_0x_1,\ldots,x_0x_{n-1},Q_t),
\qquad \Omega_t^{\boxtimes}=\ker\phi_t.
$$
对每个适当类型 $t$，$\Omega_t^{\boxtimes}$ 是否都有一组 $K$-基，其基元素都属于 $\mathbb{Z}[\alpha_1,\alpha_2,\alpha_3,x_0,\ldots,x_{n-1}]$，并且对两组未定元完全展开后，每个出现的单项式的系数都严格为正？
