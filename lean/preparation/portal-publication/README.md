# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Meunson–Deesuwan Conjecture 15 on quantum data processing for relative quantumness under commutativity-preserving channels

## Original statement

    Let $\mathcal H$ be any finite-dimensional complex Hilbert space. Take density operators $\rho,\sigma$ on $\mathcal H$ with $\rho\sigma\ne\sigma\rho$, and take any $\varepsilon\in(0,1)$. Let $\mathcal N\colon\mathcal B(\mathcal H)\to\mathcal B(\mathcal H)$ be a commutativity-preserving, completely positive, trace-preserving channel. Suppose
    $$
    \operatorname{supp}\bigl(\mathcal N(\rho_\varepsilon)\bigr)
    \subseteq \operatorname{supp}\bigl(\mathcal N(\sigma_\varepsilon)\bigr).
    $$
    Does the following chain of inequalities hold for every such choice?
    
    $$
    Q(\rho_\varepsilon\Vert\sigma_\varepsilon)
    \;\ge\;Q\bigl(\mathcal N(\rho_\varepsilon)\Vert\mathcal N(\sigma_\varepsilon)\bigr)
    \;\ge\;0.
    $$

## Source or original work

    Atirat Meunson and Tanapat Deesuwan, “Cumulant-based quantum relative Rényi functional,” arXiv:2606.31205v1 (2026), DOI 10.48550/arXiv.2606.31205. §VIII.A, Conjecture 15, Eq. (201), PDF p. 18. Definition 4 and the paragraph preceding the conjecture specify the channel and output support condition. See §II, Eq. (4), p. 2, §IV, Eqs. (30) and (32), p. 6, and §VII, Eqs. (193) and (196), p. 17.

## Definitions and assumptions

    A density operator is positive semidefinite with trace one. Write $d=\dim\mathcal H$ and let $\operatorname{supp}(A)$ denote the range of $A$. Complete positivity means positivity of $\mathcal N\otimes\operatorname{id}_{M_k(\mathbb C)}$ for every finite ancillary dimension $k$. Trace preservation holds on every matrix. Commutativity preservation means that $\mathcal N(A)$ and $\mathcal N(B)$ commute whenever $A$ and $B$ are commuting density operators.
    
    $$
    A_\varepsilon=(1-\varepsilon)A+\frac{\varepsilon}{d}I,
    \qquad Q(A\Vert B)=\ln\operatorname{Tr}\bigl[A\exp(\ln B-\ln A)\bigr].
    $$
    
    Here $Q=-S_0^Q$ for the regularized inputs, and the same trace formula is applied to the channel outputs. The matrix logarithms act on the support for singular outputs. The two regularized inputs are positive definite, so their images under a positive linear map have the same support. The Lean matrix logarithm agrees on that support and is extended by zero on the common kernel.
