# The maximum in the first ten million terms of Shannon’s spiral with distinct line sums

## Original statement

The maximum among $a(1),\ldots,a(10^7)$ is $248$, and $a(6454127)=248$.

## Source or original work

Scott R. Shannon reported the computation in July 2026 and supplied a shorter table. Sudharsan Rajendiran and stjordanis recorded the rule and structural results in Open Math Agents.

## Definitions and assumptions

Write $a(1)=1$ at the origin of the square grid. Move right, up, left and down cyclically, walking $1,1,2,2,3,3,\ldots$ cells on successive runs. At each new cell choose the least positive integer for which, after placing it, all occupied row totals and all occupied column totals together are pairwise distinct. Each occupied line contributes one sum of its filled cells. Update both affected totals simultaneously. Entries may repeat. The test begins with $a(2)$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Scott R. Shannon on distinct row and column sums along a square spiral

https://raw.githubusercontent.com/oeis/oeisdata/539e9c691cf8155b3c1aee211f57bd15f6acab75/seq/A398/A398149.seq

Paper 6b2f8341261a73f3bc59efd9 / 3 / root

SHA-256: dd7b06dcba3b4d5ccbf3d884c127041901094ddc5cc2c5087fd619cd89cc73dd

Scott R. Shannon, OEIS A398149, revision fifteen, lines five and six, finite maximum and a specified occurrence.

%N A398149 a(1) = 1; for n > 1, a(n) is the smallest positive number on a square spiral such the resulting sums of the numbers in each row and column is distinct.
%C A398149 In the first ten million terms the lowest number not to appear is 153; it is conjectured all positive numbers eventually appear. In this range the largest value is a(6454127) = 248.
