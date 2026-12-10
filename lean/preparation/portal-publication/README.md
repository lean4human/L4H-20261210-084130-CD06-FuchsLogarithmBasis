# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fuchs’s question on diagonalizing the matrix inside the logarithm for the accessible information bound

## Original statement

    Let \(\rho_0,\rho_1\) be density matrices in finite dimension \(d\). For a \(d\times d\) matrix \(X\), write
    $$
    K(X)=I_d\otimes X+\overline{X}\otimes I_d,
    $$
    where the bar denotes entrywise complex conjugation. In a candidate orthonormal basis of the original Hilbert space, given by a unitary \(U\), set \(\rho_j^{(U)}=U^\dagger\rho_jU\), \(\widetilde{\rho}_0=K(\rho_0^{(U)})\), and \(\widetilde{\Delta}=K(\rho_1^{(U)}-\rho_0^{(U)})\).
    
    For every such pair and every \(0<t\le 1\), does there exist a unitary \(U\) for which the following \(d^2\times d^2\) matrix is diagonal in the coordinates obtained by stacking the columns?
    $$
    I_{d^2}+t\,\widetilde{\rho}_0^{-1/2}\,\widetilde{\Delta}\,\widetilde{\rho}_0^{-1/2}.
    $$
    For a fixed \(U\), every off-diagonal entry is \(t\) times a coefficient independent of \(t\). Thus the same \(U\) works at every positive \(t\) if it works at one.

## Source or original work

    Christopher A. Fuchs, Distinguishability and Accessible Information in Quantum Theory, PhD dissertation, University of New Mexico, dated 22 December 1995, arXiv:quant-ph/9601020v1 (23 January 1996). §3.5.3, “Kronecker Product Methods,” printed p. 78 (PDF p. 87), the final paragraph immediately after Eq. (3.244), beginning “Eq. (3.244) contains the algorithm”.

## Definitions and assumptions

    Both matrices are complex Hermitian positive definite with trace one, and \(\rho_1-\rho_0\) is invertible. The exponent \(-1/2\) denotes the inverse of the positive square root.
