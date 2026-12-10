# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the even-depth permuted brickwork moment positive semidefinite on four sites?

## Original statement

    Let $U$ be the unitary implemented by the depth-$d$ permuted brickwork random circuit on four sites of local dimension $q$. Write $\overline U$ for entrywise complex conjugation. Its vectorized second moment is
    
    $$M_{q,d}=\mathbb E\bigl[\overline U\otimes\overline U\otimes U\otimes U\bigr].$$
    
    Is $M_{q,d}$ positive semidefinite for every integer $q\ge 2$ and every even integer $d\ge 2$?

## Source or original work

    Daniel Belkin, James Allen, and Bryan K. Clark. Apparent Universal Behavior in 2nd Moments of Random Quantum Circuits. arXiv:2510.23726v2 (24 July 2026). §5.2, PDF and printed p. 12, paragraph defining permuted brickwork, final sentence “It is unclear if the vectorization is PSD at even depths.” The second-moment vectorization is Eq. (3) in §2.1, p. 2.

## Definitions and assumptions

    Label the sites $0,1,2,3$. In each layer the two pairs are one of the three perfect matchings $\{01,23\}$, $\{02,13\}$, or $\{03,12\}$, with $ij$ denoting the unordered pair $\{i,j\}$. Sample the length-$d$ matching list uniformly subject to the union of every two consecutive matchings being connected. On four sites this is equivalent to requiring that consecutive matchings be distinct.
    
    Conditionally on the matching list, sample all two-site gates independently from normalized Haar measure on $\mathrm U(q^2)$. Each gate acts on its assigned pair and as the identity on the other sites. The two gates in a layer act in parallel. If $L_i$ is the unitary of layer $i$, then $U=L_{d-1}\cdots L_0$. The expectation averages over both the matching list and the gates.
