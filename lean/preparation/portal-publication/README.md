# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    DeBrota–Fuchs–Stacey Conjecture 3 on Half-Integer Inverse Gram Entries of Orthocross MICs

## Original statement

    Let $d$ be a positive integer and let $(|j\rangle)_{j=1}^d$ be any orthonormal basis of $\mathbb{C}^d$. Form the $d^2$ rank-one projectors $\Pi_\alpha$ onto the vectors below, using the last two vectors for each pair $j<k$.
    
    $$
    |j\rangle,\qquad \frac{|j\rangle+|k\rangle}{\sqrt{2}},\qquad
    \frac{|j\rangle+i|k\rangle}{\sqrt{2}}\quad (j<k).
    $$
    
    The orthocross minimal informationally complete measurement (MIC) and its Gram matrix are given by
    
    $$
    \Omega=\sum_{\alpha=1}^{d^2}\Pi_\alpha,\qquad
    E_\alpha=\Omega^{-1/2}\Pi_\alpha\Omega^{-1/2},\qquad
    G_{\alpha\beta}=\operatorname{tr}(E_\alpha E_\beta).
    $$
    
    Here $\Omega^{-1/2}$ is the positive square root of $\Omega^{-1}$. Show that $G$ is invertible and that every entry of its inverse is an integer or a half-integer.
    
    $$
    (G^{-1})_{\alpha\beta}\in\tfrac12\mathbb{Z}\subset\mathbb{R}
    \qquad\text{for all }\alpha,\beta.
    $$

## Source or original work

    John B. DeBrota, Christopher A. Fuchs and Blake C. Stacey, The Varieties of Minimal Tomographically Complete Measurements, arXiv:1812.08762v5 (2020), DOI 10.1142/S0219749920400055. arXiv:1812.08762v5, §3.2 “MICs from Random Bases”, Conjecture 3, printed and PDF p. 9. Construction in Eqs. (30)–(35), pp. 8–9, and Gram matrix in Eq. (2), p. 2.

## Definitions and assumptions

    $d\ge 1$ is arbitrary. The basis is orthonormal over $\mathbb{C}$, so its columns form a unitary $U$. In both cross families use exactly the pairs $1\le j<k\le d$. The trace is the usual unnormalized matrix trace.
