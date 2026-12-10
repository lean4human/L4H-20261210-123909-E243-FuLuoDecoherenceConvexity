# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fu–Luo conjecture on convexity of the square-root decoherence measure

## Original statement

    For every finite-dimensional setup described below, hold the pointer basis, product environment state, and local unitaries fixed. Is the Fu–Luo decoherence measure $D(\rho\mid\Pi,U)=J(\rho\circ\Omega,\Pi)-J(\rho,\Pi)$ convex in the initial system density matrix $\rho$? Equivalently, the conjecture asserts that for all system density matrices $\rho,\sigma$ and every real $t\in[0,1]$,
    $$D(t\rho+(1-t)\sigma\mid\Pi,U)\le tD(\rho\mid\Pi,U)+(1-t)D(\sigma\mid\Pi,U).$$

## Source or original work

    Shuangshuang Fu and Shunlong Luo, Quantifying Decoherence via Increases in Classicality, Entropy 23(12), 1594 (2021). DOI 10.3390/e23121594. §3, p. 10 of 20, unnumbered conjecture immediately after Proposition 3. See Eq. (27) on p. 10 for D, Eq. (17) on p. 7 for J, and Eqs. (18)–(22) on pp. 7–9 for the coupling, product initialization, and reduced dynamics.

## Definitions and assumptions

    Let the system have dimension $d$ and pointer basis $\{|i\rangle\}_{i=1}^d$, with projectors $\Pi_i=|i\rangle\langle i|$. The environment is $\bigotimes_{i=1}^d H_{E_i}$, with arbitrary finite-dimensional factors and initial product state $\rho_E=\bigotimes_{i=1}^d\tau_i$. Each $\tau_i$ is a density matrix and each $U_i$ is unitary on $H_{E_i}$. Write $\widehat U_i$ for $U_i$ tensored with the identities on all other factors. The controlled unitary $\sum_i\Pi_i\otimes\widehat U_i$ acts on the initial product of the system and environment states. In pointer coordinates the reduced system state is $\rho\circ\Omega$, where $\circ$ is entrywise multiplication and $\Omega_{ij}=\operatorname{tr}(\widehat U_i\rho_E\widehat U_j^\dagger)$. Here $J(\eta,\Pi)=1+\sum_{i=1}^d(\langle i|\sqrt{\eta}|i\rangle)^2$, using the positive square root. A density matrix is positive semidefinite and has trace one.
