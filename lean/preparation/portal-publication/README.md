# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dihedral symmetry of even Coxeter friezes (Kozaki–Kakei, Conjecture 13)

## Original statement

    Let \(m\ge 2\) be an integer with \(m\ne 3\), and set \(K=\mathbb C(X)\). For a \(2\times 2m\) matrix \(Z\) over \(K\), write \(D_{i,j}(Z)\) for the determinant of its columns \(i,j\), taken in that order. Call \(Z\) double-normalized if all minors on distinct columns are nonzero, its first three columns are \((0,-1)^{\mathsf T},(1,0)^{\mathsf T},(1,1)^{\mathsf T}\), and
    \[
    D_{i,i+1}(Z)=1\quad(1\le i<2m),\qquad D_{1,2m}(Z)=1.
    \]
    
    Call a permutation \(\sigma\) of the \(2m\) columns allowable if, for every double-normalized matrix \(Z\), reordering its columns by \(\sigma\) gives a matrix \(Z^\sigma\) with a unique double-normalized representative \(W\) of the form
    \[
    W=LZ^\sigma R,\qquad L\in\mathrm{GL}_2(K),\qquad
    R=\operatorname{diag}(d_1,\ldots,d_{2m}),\quad d_i\in K^\times.
    \]
    The conjecture asserts that \(\sigma\) is allowable if and only if it is a rotation or reflection of the cyclically ordered columns.

## Source or original work

    Yuta Kozaki and Saburo Kakei, Coxeter Group Symmetries of Frieze Patterns, arXiv:2611.25785v1 (2026). §3, Conjecture 13 (printed p. 9). The double normal form and matrix equivalence are specified in §2, equations (12)–(16), (24)–(26), and Theorem 7(ii) (pp. 3–6).

## Definitions and assumptions

    The reordered matrix has original column \(\sigma(i)\) in position \(i\). Uniqueness is for \(W\). The closing minor has the ordered pair \((1,2m)\). With column labels in \(\mathbb Z/(2m)\mathbb Z\), the permutations in \(\mathcal D_{2m}\) are \(i\mapsto a+i\) and \(i\mapsto a-i\), with the same \(a\) for every \(i\).
