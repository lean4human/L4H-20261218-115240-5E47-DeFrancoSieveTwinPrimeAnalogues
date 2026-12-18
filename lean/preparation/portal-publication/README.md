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

## Source attribution

Authors: Mario DeFranco

Location: arXiv:2612.20192v1, Section 5.2, “Twin primes,” printed pp. 17–18, initial sieve and recurrence, literal prime pair in each closed interval, and prime indicator for pairs retained by the next sieve stage.

Mario DeFranco posed the questions in Section 5.2. At Trureturing commit f756fd7a6fd9869b09ad875b9114a42b6a8d663d, the declaration exists_twin_prime_analogue supplies a strictly interior pair of surviving primes for every admissible seed list and positive stage, and gives the prime indicator value one. The interior pair supplies both requested prime existences under the original closed interval convention.

Previous manuscript commit: `fc87be1e615ef7df3d37d067d513b980b97f8c5b`

## 中文题名

DeFranco 筛法的每个区间内都有孪生素数类比对吗？

## 中文题面

对于任意整数列表 $(k_1,\ldots,k_m)$，若 $m\ge 2$ 且每个 $j$ 均满足 $k_j>1$，那么对每个整数 $i\ge 1$，下述筛法的区间 $[M_i,M_{i+1}]$ 内是否都存在一个孪生素数类比对 $(p,q)$？

对于同样的输入，素数对的布尔指示函数是否恒等于一？它等于一，当且仅当该区间内存在一个孪生素数类比对，且 $p$ 和 $q$ 都属于 $B_{i+1}$。两问的区间条件均为 $M_i\le q\le M_{i+1}$。

## 中文假设

初始列表允许重复项。集合 $S_1$ 只保留不同的元素，计算 $M_1$ 时则按列表中每个元素的重数计入乘积。

$$
S_1=\{k_j:1\le j\le m\},\qquad
M_0=1,\qquad M_1=\prod_{j=1}^{m}k_j.
$$

对正整数集合 $S$，记 $\mathbb{N}S$ 为其中元素的正整数倍所成的集合。筛法的第一阶段由下式给出。

$$
\mathbb{N}S=\{cs:c\in\mathbb{Z},\ c\ge 1,\ s\in S\},\qquad
A_1=([1,M_1]\cap\mathbb{Z})\setminus S_1,\qquad
B_1=A_1\setminus(\mathbb{N}S_1).
$$

对每个整数 $i\ge 1$，按下式递推。

$$
\begin{aligned}
M_{i+1}&=M_i\prod_{b\in B_i}b,\\
A_{i+1}&=\{b+rM_i:b\in B_i,\ r\in\mathbb{Z},\ 0\le r<M_{i+1}/M_i\},\\
B_{i+1}&=A_{i+1}\setminus\bigl(\mathbb{N}(B_i\setminus\{1\})\bigr).
\end{aligned}
$$

第 $i$ 阶段的孪生素数类比对是指一对素数 $(p,q)$，存在正整数 $r,t_1,t_2$，使下列条件成立。

$$
\begin{gathered}
p\in A_i\cup A_{i+1},\qquad q\in A_{i+1},\\
p=rM_1-t_1,\qquad q=rM_1+t_2,\qquad t_2-t_1<M_1,\\
t_2\notin\mathbb{N}S_1,\qquad M_1-t_1\notin\mathbb{N}S_1.
\end{gathered}
$$

$t_2-t_1$ 和 $M_1-t_1$ 都在整数 $\mathbb{Z}$ 中计算。

## 中文来源说明

Mario DeFranco，《On periodic sequences arising from multiplying by powers of 3》（关于乘以三的幂所产生的周期序列），arXiv:2612.20192v1（2026 年），第 5.2 节「孪生素数」，印刷页码第 17–18 页。素数对的存在性问题与指示函数问题见第 18 页。
