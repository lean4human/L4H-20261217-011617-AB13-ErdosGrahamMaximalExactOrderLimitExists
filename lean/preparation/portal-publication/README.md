# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Existence of the Erdős–Graham limit for maximal exact orders of additive bases

## Original statement

    For each integer $r\ge 2$, let $g(r)$ be the greatest finite exact order attained by an asymptotic additive basis of ordinary order $r$. Show that the ordinary real limit $$\lim_{r\to\infty}\frac{g(r)}{r^2}$$ exists. The original question also asks to determine the value if possible.

## Source or original work

    Paul Erdős and Ronald L. Graham, On bases with an exact order, Acta Arithmetica 37 (1980), concluding remarks, question 1, p. 206. The orders are defined on p. 201 and the extremal function on p. 203.

## Definitions and assumptions

    Work with $A\subseteq\mathbb{N}=\{0,1,2,\ldots\}$ and allow repeated summands. The ordinary order is the least $r$ for which each sufficiently large integer is a sum of at most $r$ elements of $A$. If there is a $k$ for which each sufficiently large integer is a sum of exactly $k$ elements of $A$, the exact order is the least such $k$. Only bases with a finite exact order contribute to $g(r)$. The supremum of the attainable exact orders is required to be finite and attained for every $r\ge 2$.
