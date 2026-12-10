# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Caputa–Di Giulio–Loc’s subsystem Lanczos positivity conjecture (first coefficient in finite dimensions)

## Original statement

    Let $A$ and $B$ be finite-dimensional complex Hilbert spaces. For a unit vector $\psi$ on $A\otimes B$ and a time-independent Hermitian Hamiltonian $H$ on $A\otimes B$, define the subsystem return amplitude by
    $$
    U(t)=e^{-\mathrm{i}tH},\qquad
    \rho_A(t)=\operatorname{Tr}_B\!\left(U(t)|\psi\rangle\langle\psi|U(t)^\dagger\right),\qquad
    R_A(t)=\frac{\operatorname{Tr}(\rho_A(t)\rho_A(0))}{\operatorname{Tr}(\rho_A(0)^2)}.
    $$
    Write $\mu_n^{(A)}=R_A^{(n)}(0)$. Is the first squared subsystem Lanczos coefficient strictly positive for every such choice of $A,B,\psi,H$?
    $$
    \bigl(b_1^{(A)}\bigr)^2=\bigl(\mu_1^{(A)}\bigr)^2-\mu_2^{(A)}>0.
    $$
    This is the finite-dimensional $n=1$ clause of the all-index conjecture in §3.1.

## Source or original work

    Pawel Caputa, Giuseppe Di Giulio, and Tran Quang Loc, “Complexity Inequalities for Quantum Subsystems,” arXiv:2606.20790v2, 30 June 2026. DOI 10.48550/arXiv.2606.20790. §3.1, printed pp. 14–15 (PDF pp. 15–16), Eqs. (3.1)–(3.3) and (3.5). The positivity conjecture is in the paragraph at the bottom of printed p. 15. This target records its finite-dimensional n = 1 clause.

## Definitions and assumptions

    Both subsystem dimensions vary over the finite dimensions. The joint initial state is pure and normalized and may be entangled. The Hamiltonian is any fixed Hermitian matrix on the joint space, and time $t$ is real. In product coordinates, $\operatorname{Tr}_B(X)_{ij}=\sum_k X_{(i,k),(j,k)}$. The denominator is the purity of the initial reduced state. Both traces in the ratio are real, as represented by their real parts in Lean.
