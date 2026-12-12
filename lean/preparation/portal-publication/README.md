# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A characteristic-root criterion for zero-sum prefix counts

## Original statement

    Does the following equivalence hold?
    
    > Let $(a_n)_{n\ge 1}$ be a sequence of positive integers satisfying a linear recurrence with constant integer coefficients, and let $P(x)\in\mathbb{Z}[x]$ be the characteristic polynomial of its minimal recurrence. For every finite set $D\subset\mathbb{Z}$, define
    >
    > $$S_n(D) = \#\left\{(\varepsilon_1,\ldots,\varepsilon_n)\in D^n : \sum_{i=1}^n \varepsilon_i a_i = 0\right\}.$$
    >
    > Then $(S_n(D))_{n\ge 1}$ satisfies a constant-coefficient linear recurrence for every finite set $D\subset\mathbb{Z}$ if and only if $P(x)$ has no roots on the unit circle, every root outside the unit circle is simple, and the ratio of any two roots outside the unit circle is a root of unity.
    
    Quoted from John C’s MathOverflow question 516232, revision 2, with HTML formatting adapted for display. [Original revision](https://mathoverflow.net/revisions/516232/2) · [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

## Source or original work

    John C, MathOverflow question 516232, Conjecture in revision 2, 2026. CC BY-SA 4.0.

## Definitions and assumptions

    The minimal characteristic polynomial is the monic integer polynomial of least degree whose forward-shift recurrence holds at every positive index. Roots are taken over the complex numbers. Each count is over ordered assignments to the original prefix, so positions with the same weight still index separate digits. The digit set may be empty. The count recurrence may use complex coefficients and hold from a sufficiently large index. Its order, coefficients, and starting index may depend on the digit set.
