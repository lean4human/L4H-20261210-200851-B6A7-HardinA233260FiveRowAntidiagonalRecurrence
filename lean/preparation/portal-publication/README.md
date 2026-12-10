# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s seven-lag recurrence for five-row antidiagonal arrays (OEIS A233260)

## Original statement

    For each positive integer $n$, let $a(n)$ count the $5\times n$ arrays $A=(a_{r,j})$ with entries in $\{0,1,2,3,4,5\}$. Index rows and columns from zero. Impose the following conditions.
    
    - The top-left entry is $a_{0,0}=0$.
    - The two entries at each horizontal pair $(r,j),(r,j+1)$ and each antidiagonal pair $(r,j+1),(r+1,j)$ are distinct and their sum differs from $5$. These rules apply whenever both cells lie in the array.
    - In the order of increasing row-major index $rn+j$, every occurrence of $2$, $3$, or $4$ has an earlier $1$, and every occurrence of $3$ has an earlier $2$. Colours may be absent.
    
    Prove or disprove Hardin’s empirical assertion that the following equality holds in $\mathbb{Z}$ for every integer $n>11$.
    
    $$
    \begin{aligned}
    a(n)={}&512a(n-1)-65536a(n-2)+2490368a(n-3)\\
    &+17825792a(n-4)-2818572288a(n-5)\\
    &+51539607552a(n-6)-274877906944a(n-7).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233260 (entry dated 6 December 2013), revision 7. The NAME and OFFSET fields define the count from positive widths. The FORMULA field labels the recurrence for $n>11$ “Empirical”.

## Definitions and assumptions

    Each array satisfying the stated first-occurrence and adjacency constraints is counted once. Width is a positive integer.
