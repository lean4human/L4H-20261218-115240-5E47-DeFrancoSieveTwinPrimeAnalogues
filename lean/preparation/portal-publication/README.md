# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does every DeFranco sieve interval contain a twin-prime analogue?

## Original statement

    For every list of integers $(k_1,\ldots,k_m)$ with $m\ge 2$ and $k_j>1$ for each $j$, and every integer $i\ge 1$, does the sieve below have a twin-prime analogue $(p,q)$ in $[M_i,M_{i+1}]$?
    
    For the same inputs, is the Boolean prime indicator always one? It is one exactly when there is a twin-prime analogue in that interval with both $p$ and $q$ in $B_{i+1}$. In both questions the interval condition is $M_i\le q\le M_{i+1}$.

## Source or original work

    Mario DeFranco, On periodic sequences arising from multiplying by powers of 3, arXiv:2612.20192v1 (2026), Section 5.2, “Twin primes,” printed pp. 17–18. The prime pair and prime-indicator questions are on p. 18.

## Definitions and assumptions

    The seed list can repeat entries. The set $S_1$ contains the distinct entries, and the product for $M_1$ uses every list entry with its multiplicity.
    
    $$
    S_1=\{k_j:1\le j\le m\},\qquad
    M_0=1,\qquad M_1=\prod_{j=1}^{m}k_j.
    $$
    
    For a set $S$ of positive integers, write $\mathbb{N}S$ for its positive integer multiples. The first sieve stage is given by the following formulas.
    
    $$
    \mathbb{N}S=\{cs:c\in\mathbb{Z},\ c\ge 1,\ s\in S\},\qquad
    A_1=([1,M_1]\cap\mathbb{Z})\setminus S_1,\qquad
    B_1=A_1\setminus(\mathbb{N}S_1).
    $$
    
    For every integer $i\ge 1$, use the recursion below.
    
    $$
    \begin{aligned}
    M_{i+1}&=M_i\prod_{b\in B_i}b,\\
    A_{i+1}&=\{b+rM_i:b\in B_i,\ r\in\mathbb{Z},\ 0\le r<M_{i+1}/M_i\},\\
    B_{i+1}&=A_{i+1}\setminus\bigl(\mathbb{N}(B_i\setminus\{1\})\bigr).
    \end{aligned}
    $$
    
    A twin-prime analogue at stage $i$ is a pair of primes $(p,q)$ satisfying the following conditions for some positive integers $r,t_1,t_2$.
    
    $$
    \begin{gathered}
    p\in A_i\cup A_{i+1},\qquad q\in A_{i+1},\\
    p=rM_1-t_1,\qquad q=rM_1+t_2,\qquad t_2-t_1<M_1,\\
    t_2\notin\mathbb{N}S_1,\qquad M_1-t_1\notin\mathbb{N}S_1.
    \end{gathered}
    $$
    
    Both subtractions in $t_2-t_1$ and $M_1-t_1$ are in $\mathbb{Z}$.
