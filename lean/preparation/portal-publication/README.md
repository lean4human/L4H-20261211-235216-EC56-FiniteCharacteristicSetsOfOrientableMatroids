# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite characteristic sets of orientable matroids

## Original statement

    Which finite sets $P$ of primes are the exact characteristic set of some finite orientable matroid $M$? Determine this for every $P$, including the empty set. The required equality is
    $$
    P=\{\,\operatorname{char} K \mid K\text{ is a field over which }M\text{ is linearly representable}\,\}.
    $$
    Give a single computable criterion that decides membership in this class from a finite list of the primes in $P$. The answer must depend only on the set of entries.

## Source or original work

    Santiago Morales’s December 2026 preprint on orientable matroids, Section Five, Question Five point Two, on page eleven.

## Definitions and assumptions

    A linear representation of a matroid $M$ on a finite ground set $E$ over a field $K$ assigns a vector in a $K$-vector space to each element of $E$. For every subset $I\subseteq E$, $I$ is independent in $M$ if and only if the indexed vectors for $I$ are linearly independent. The equality of characteristic sets requires a representing field of each characteristic in $P$ and excludes representing fields of every characteristic outside $P$, including characteristic zero.
    
    For a matroid of rank $r$, orientability means that there is a nonzero alternating map $\chi:E^r\to\{-1,0,1\}$ with nonzero values exactly on the ordered bases. When $r\ge 2$, for every $X\in E^{r-2}$ and $a,b,c,d\in E$, the set of the three values
    $$
    \chi(X,a,b)\chi(X,c,d),\qquad
    -\chi(X,a,c)\chi(X,b,d),\qquad
    \chi(X,a,d)\chi(X,b,c)
    $$
    is either $\{0\}$ or contains both $-1$ and $1$. In rank zero, the empty tuple can be assigned sign one. The witness may have any finite ground-set size and any rank.
