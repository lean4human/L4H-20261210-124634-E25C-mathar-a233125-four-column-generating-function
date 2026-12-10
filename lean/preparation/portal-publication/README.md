# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s generating function for four-column arrays in OEIS A233125

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times4$ arrays with entries in $\{0,1,2,3,4,5\}$ satisfying the following conditions.
    
    - The upper-left entry is $0$.
    - Two horizontally or vertically adjacent entries are unequal and their sum is not $5$.
    - Read the rows from top to bottom and each row from left to right. Every occurrence of $2$, $3$ or $4$ must have an earlier $1$, and every occurrence of $3$ must also have an earlier $2$.
    
    Prove Mathar’s ordinary generating function for these counts.
    $$
    \sum_{n\ge 1} a(n)x^n=\frac{x(10-704x+14336x^2-81920x^3)}{(1-16x)(1-144x+3840x^2-24576x^3)}.
    $$

## Source or original work

    R. H. Hardin, OEIS A233125 (4 December 2013), NAME and OFFSET. R. J. Mathar’s ordinary generating function is the second FORMULA line, dated 31 October 2015 and marked “Empirical”.

## Definitions and assumptions

    No colour is required to occur except $0$. Diagonal neighbours are unconstrained. Set $a(0)=0$. Interpret the identity as one of formal power series over $\mathbb Z$, with the denominator cleared in Lean. Its degree-zero coefficient is $1$.
