# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Canonical optimality for the two-center choice-number threshold

## Original statement

    For every integer $\ell\ge 6$, the choice-number threshold $t_2(\ell)$ equals the covering number $U_2(\ell)$ of the canonical family with two disjoint centers.
    $$
    t_2(\ell)=U_2(\ell).
    $$

## Source or original work

    Julian Allagan, Benkam Bobga Jr., Kevin Pereyra, Fidele F. Ngwane, and Shanzhen Gao. Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs. arXiv:2612.00371v1, 30 November 2026. Section Eight, Conjecture 8.1 on page 35.

## Definitions and assumptions

    Let $K_{m,n}$ be the complete bipartite graph with parts of sizes $m$ and $n$. A graph is $\ell$-choosable if every assignment of $\ell$-element color lists to its vertices admits a proper coloring from the lists. The threshold $t_2(\ell)$ is the least integer $n\ge 1$ for which $K_{\ell+2,n}$ is not $\ell$-choosable.
    
    For an indexed family $\mathcal F$ of $\ell+2$ lists of size $\ell$, a hitting set is a subset of the union of the lists that meets every list. The family is admissible if every hitting set has at least $\ell$ colors. A completion of an admissible family is a set of $\ell$-element subsets of that union such that each inclusion-minimal hitting set contains at least one member of the completion. The covering number $\operatorname{cov}_{\ell}(\mathcal F)$ is the least size of a completion. The covering criterion identifies $t_2(\ell)$ with the minimum of $\operatorname{cov}_{\ell}(\mathcal F)$ over all admissible indexed families of $\ell+2$ lists of size $\ell$. Repeated lists are allowed in the indexed family.
    
    The canonical family $\mathcal F_0$ consists of $\ell$ pairwise disjoint blocks of size $\ell$ and two disjoint transversals of those blocks. Each transversal contains one color from each block and is called a center. The exact covering formula for $\ell\ge 3$ gives
    $$
    U_2(\ell)=\operatorname{cov}_{\ell}(\mathcal F_0)
    =\ell^\ell-2(\ell-1)^\ell+(\ell-2)^\ell+\ell(\ell-2)^{\ell-2}.
    $$
