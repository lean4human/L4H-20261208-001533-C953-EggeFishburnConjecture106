# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Egge’s Conjecture 10.6 on Fishburn permutations avoiding 2143, 1423, and 3124

## Original statement

    A permutation of length $n$ is an ordering of $1,\ldots,n$. It contains a classical pattern $\sigma$ if it has a subsequence whose entries have the same relative order as those of $\sigma$. It avoids $\sigma$ if it has no such subsequence.
    
    A permutation $\pi$ is Fishburn if there are no indices $i,j$ with $1\le i$, $i+1<j\le n$, and $\pi_i=\pi_j+1<\pi_{i+1}$. Let $F_n(2143,1423,3124)$ be the set of length-$n$ Fishburn permutations that avoid each of the three classical patterns $2143$, $1423$, and $3124$.
    
    As printed, Egge’s conjecture asserts that for every integer $n\ge1$,
    $$
    |F_n(2143,1423,3124)|=2\binom{n+1}{3}+n+1.
    $$

## Source or original work

    Eric S. Egge. Pattern-Avoiding Fishburn Permutations and Ascent Sequences. arXiv:2208.01484v1 (2022). DOI 10.48550/arXiv.2208.01484. §10, Conjecture 10.6 (p. 36). The Fishburn condition and classical pattern avoidance are defined in §1 (pp. 1 and 3).

## Definitions and assumptions

    $n$ is a positive integer. Permutations are of $1,\ldots,n$. The three listed patterns are avoided in the classical sense, and the permutations satisfy the Fishburn condition.
