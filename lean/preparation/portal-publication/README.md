# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Logarithmic energy monotonicity for square sample covariance matrices (Chafaï–Dadoun–Youssef, Question 1.3)

## Original statement

    For a fixed entry law $\rho$ as below, let $X_n$ be the $n\times n$ matrix of independent entries and let $\lambda_1,\ldots,\lambda_n$ be the eigenvalues of $X_nX_n^*/n$, counted with algebraic multiplicity. Here $X_n^*$ is the conjugate transpose. Write $\mu_n=\frac1n\sum_{i=1}^n\delta_{\lambda_i}$ and $\bar\mu_n=\mathbb E[\mu_n]$, where the expectation is taken over $X_n$.
    
    For these measures on $[0,\infty)$ define the penalized logarithmic energy by
    $$
    \mathcal E^{(1)}(\nu)=
    \iint \log\!\frac{1}{|x-y|}\,d\nu(x)\,d\nu(y)
    +\int x\,d\nu(x).
    $$
    The kernel is $+\infty$ on the diagonal, and the energy is interpreted in the extended reals. Let $\mu_{\mathrm{MP}}$ be the square Marchenko–Pastur law, with density $\frac{\sqrt{4-x}}{2\pi\sqrt{x}}$ for $0<x<4$ and zero elsewhere.
    
    For every such $\rho$, is it true that
    $$
    \mathcal E^{(1)}(\bar\mu_{n+1})\le \mathcal E^{(1)}(\bar\mu_n)
    \quad\text{for all }n\ge 1,\qquad
    \lim_{n\to\infty}\mathcal E^{(1)}(\bar\mu_n)=\mathcal E^{(1)}(\mu_{\mathrm{MP}})?
    $$

## Source or original work

    Djalil Chafaï, Benjamin Dadoun, and Pierre Youssef, Monotonicity of the Logarithmic Energy for Random Matrices, arXiv:2212.06090v2, 8 April 2024. §1, Question 1.3, printed p. 4. The logarithmic energy is defined on p. 2.

## Definitions and assumptions

    Fix a probability law $\rho$ on $\mathbb C$ with $\int_{\mathbb C} z\,d\rho(z)=0$ and $\int_{\mathbb C}|z|^2\,d\rho(z)=1$. For each integer $n\ge 1$, all $n^2$ entries of $X_n$ are independent with this same law. The second moment condition implies integrability of the entries.
