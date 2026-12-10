# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The refined Bessis–Moussa–Villani spectral-power lower bound at (5,4) in every finite dimension

## Original statement

    Let $d$ be a positive integer and let $A,B\in M_d(\mathbb C)$ be positive semidefinite. Let $\mathcal W_{5,4}$ be the set of all $\binom{9}{4}=126$ ordered words with five copies of the letter $A$ and four copies of the letter $B$. For each word $w$, let $w(A,B)$ be the matrix product in the order of its letters. Does the following inequality hold for every such pair in every finite dimension?
    
    $$
    \frac{1}{126}\sum_{w\in\mathcal W_{5,4}}\operatorname{Tr}\bigl(w(A,B)\bigr)
    \ \ge\ \operatorname{Tr}\bigl((A^{5/4} B)^4\bigr).
    $$
    
    Here $\operatorname{Tr}$ is the ordinary unnormalized trace and $A^{5/4}$ is the spectral power, also defined for singular $A$. Reversing a word conjugates its trace and permutes the words, so their average trace is real. By cyclicity the right-hand trace equals $\operatorname{Tr}((A^{5/8} B A^{5/8})^4)$ and is real.

## Source or original work

    Daniel Hägele, arXiv:2611.00129v1 (29 October 2026), §1, p. 2, display (Eₙ,ₘ) at n=5 and m=4. Theorem 2 on p. 2 gives the proved range. Lemma 2 on p. 3 relates this stronger product comparison to the exponential lower bound in equation (1).

## Definitions and assumptions

    $A$ and $B$ are positive semidefinite complex matrices of the same finite size. The Lean target also admits $d=0$, where both traces vanish. It compares real parts after multiplying by $126$.
