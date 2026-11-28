# Mathematical review notes

## Design parameter identity

Write C for the carrier, J for the active block indices, v = |C| and u = |A|.
Let

```text
X = { (i,S) | i ∈ J, A ⊆ S ⊆ block(i), |S| = t }.
```

For an index i whose block contains A, there are
`C(k-u,t-u)` such subsets S. This uses uniformity at the active index.
Summing over those indices gives
`number_of_blocks_through_A * C(k-u,t-u)`.

For a t-subset S of C containing A, balance gives exactly l active indices
whose blocks contain S. Such a block automatically contains A.
There are `C(v-u,t-u)` choices of S. Hence the other count is
`C(v-u,t-u) * l`.

The Lean proof realizes the two indexing sets as finsets of ambient points and
indices. The finite carrier ensures every active block and A are finite.
The proof uses `Set.ncard_eq_toFinset_card` explicitly, avoiding global
`Fintype` assumptions on either ambient type.

The quotient formula needs t ≤ k. Since u ≤ t, this implies
`t-u ≤ k-u`, so the binomial denominator is positive. Divisibility follows
directly from the multiplication identity and needs no extra positivity premise.

Check the following when reviewing.

* Balance counts active indices, so coincident blocks retain their multiplicity.
* All t-subsets quantified by balance lie in the actual carrier.
* The empty-set specialization gives `b C(k,t) = l C(v,t)`.
* For t = 2 and u = 1 the formula is `r_A(k-1) = l(v-1)`.
* For t = 0 the only relevant A is empty, because the carrier is finite.
* The quotient assertion never divides by zero under its stated hypotheses.

The proof supplies the mathematical identity itself. Its uniformity and balance
hypotheses express the standard definition of a design.

## Binomial supporting line

Put f(x) = C(x,r+1). Pascal's recurrence gives
`f(x+1)-f(x) = C(x,r)`, with the difference interpreted in a range where the
natural subtraction is exact. Monotonicity of `C(x,r)` implies that the affine
line through f(k) and f(k+1) lies below the whole sequence.
The Lean statement clears subtraction,

```text
x C(k,r) + C(k,r+1) ≤ C(x,r+1) + k C(k,r).
```

The proof handles x ≥ k by upward induction from k and x ≤ k by downward
induction expressed through k-d. Both steps use the same monotone first
difference.

When r > 0 and k ≥ r, the first difference is strictly increasing once its
upper argument is at least r. If x < k, applying the weak support bound at
x+1 and this strictness excludes equality at x. If x > k+1, applying the
weak bound at x-1 excludes equality there. Pascal's recurrence checks equality
at k and k+1.

At r = 0 the sequence is linear, so the whole sequence is an equality set.
Below the positive binomial range, several coefficients vanish, producing
additional equality points. The two hypotheses in the equality theorem account
for these cases.
