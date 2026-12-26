# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The maximum in the first ten million terms of Shannon’s spiral with distinct line sums

## Original statement

    The maximum among $a(1),\ldots,a(10^7)$ is $248$, and $a(6454127)=248$.

## Source or original work

    Scott R. Shannon reported the computation in July 2026 and supplied a shorter table. Sudharsan Rajendiran and stjordanis recorded the rule and structural results in Open Math Agents.

## Definitions and assumptions

    Write $a(1)=1$ at the origin of the square grid. Move right, up, left and down cyclically, walking $1,1,2,2,3,3,\ldots$ cells on successive runs. At each new cell choose the least positive integer for which, after placing it, all occupied row totals and all occupied column totals together are pairwise distinct. Each occupied line contributes one sum of its filled cells. Update both affected totals simultaneously. Entries may repeat. The test begins with $a(2)$.
