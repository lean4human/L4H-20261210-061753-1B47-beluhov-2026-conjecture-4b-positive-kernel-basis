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
