# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Explicit Lévy–Khintchine representation for the logarithmic derivative of a ratio of gamma products

## Original statement

    Find the nonnegative constants $a,b$ and a closed expression for the positive measure $\sigma$ on $(0,\infty)$ in the Lévy–Khintchine representation
    
    $$
    (\log f_2)'(t)=a+bt+\int_{(0,\infty)}(1-e^{-ts})\,d\sigma(s)
    \qquad(t>0).
    $$
    
    The measure must satisfy $\int_{(0,\infty)}\min\{1,s\}\,d\sigma(s)<\infty$. Prove that the following explicit constants and density give the representation for every matrix in the stated range, including the one-by-one case.
    
    $$
    a=b=0,\qquad
    d\sigma(s)=
    \left[
    \sum_{i=1}^m\frac{1}{e^{s/\alpha_i}-1}
    +\sum_{j=1}^n\frac{1}{e^{s/\beta_j}-1}
    -2\sum_{i=1}^m\sum_{j=1}^n\frac{1}{e^{s/\lambda_{ij}}-1}
    \right]\,ds
    \qquad(s>0).
    $$

## Source or original work

    Feng Qi, Wen-Hui Li, Shu-Bin Yu, Xin-Yu Du and Bai-Ni Guo. A Ratio of Many Gamma Functions and Its Properties with Applications. First preprint version, 2019. Page 8, Section Six, subsection Two, Second open problem, immediately after the Bernstein representation.

## Definitions and assumptions

    Let $m,n$ be positive integers and let $\lambda=(\lambda_{ij})$ be an $m\times n$ matrix with positive real entries. Write $\alpha_i=\sum_{j=1}^n\lambda_{ij}$ and $\beta_j=\sum_{i=1}^m\lambda_{ij}$ for the row and column sums.
    
    Use the gamma ratio in the Bernstein case of Theorem Four dot One, part two, where the denominator is squared.
    
    $$
    f_2(t)=
    \frac{\prod_{i=1}^m\Gamma(1+\alpha_i t)\prod_{j=1}^n\Gamma(1+\beta_j t)}
         {\left(\prod_{i=1}^m\prod_{j=1}^n\Gamma(1+\lambda_{ij}t)\right)^2}.
    $$
