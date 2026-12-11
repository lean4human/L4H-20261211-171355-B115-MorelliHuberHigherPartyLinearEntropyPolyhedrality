# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Morelli–Huber’s question on polyhedrality of higher-party linear entropy hulls

## Original statement

    Fix an integer $n\ge4$ and write $[n]=\{1,\dots,n\}$. For each choice of positive integers $d_1,\dots,d_n$ and each density matrix $\rho$ on $\bigotimes_{i=1}^n\mathbb C^{d_i}$, set $\rho_S=\operatorname{Tr}_{[n]\setminus S}\rho$, $p_S=\operatorname{Tr}(\rho_S^2)$ and $\tau_S=1-p_S$ for every nonempty $S\subseteq[n]$. The coordinates include the full system. Let $\mathcal T_n\subseteq\mathbb R^{2^n-1}$ be the set of all such vectors $(\tau_S)_{\varnothing\ne S\subseteq[n]}$ as the local dimensions vary independently over all finite positive values and the density matrix varies over all states on the resulting space. Form the closed convex hull
    $$
    \mathfrak L_n=\operatorname{conv}(\overline{\mathcal T_n})=\overline{\operatorname{conv}(\mathcal T_n)}.
    $$
    For every fixed $n\ge4$, does there exist a finite set $V_n\subseteq\mathbb R^{2^n-1}$ such that $\mathfrak L_n=\operatorname{conv}(V_n)$? Equivalently, do finitely many linear inequalities in the marginal linear entropies describe $\mathfrak L_n$ exactly for each such $n$?

## Source or original work

    Simon Morelli and Felix Huber. All the linear entropies of three quantum systems (2026). Section Six, Outlook, first paragraph, second sentence.

## Definitions and assumptions

    The number of parties is a fixed integer $n\ge 4$ for each hull. Each local Hilbert space is $\mathbb C^{d_i}$ for a positive integer $d_i$. The dimensions may vary independently over all finite values. A state is any positive semidefinite complex density matrix of trace one on the tensor product.
