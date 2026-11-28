# Extremal Combinatorics in Lean

A standalone Lean 4 and Mathlib development by Bibek Nagpal, with substantial OpenAI Codex assistance. Apache-2.0 licensed. See [AI disclosure](AI_DISCLOSURE.md) and [submission preparation](SUBMISSIONS.md).

## Forbidden rectangles and Zarankiewicz numbers

An incidence matrix has `m` rows, `n` columns, and `e` ones. If it contains no all-ones submatrix on `r+1` rows and `l+1` columns, then for every natural number `k`,

```text
e C(k,r) + n C(k,r+1) ≤ l C(m,r+1) + n k C(k,r).
```

For `k ≥ r` one can divide by the positive coefficient of `e` and take the floor. Varying `k` gives a family of upper bounds. For example, with seven rows, seven columns, and a forbidden two-by-two rectangle, taking `k=3` gives `3e + 21 ≤ 84`, hence `e ≤ 21`. The point-line incidence matrix of the Fano plane attains 21. The Lean construction takes the seven translates of {0,1,3} modulo seven and verifies that every pair of rows occurs together exactly once.

## Proof and declarations

- **`Zarankiewicz.roman_eq_iff`**. For `1 ≤ r ≤ k`, equality in the displayed bound holds precisely when every column has size `k` or `k+1` and every `(r+1)`-row set occurs in exactly `l` columns. Equality refers to the displayed integer equation before taking a floor.
- **`Zarankiewicz.sum_card_eq_design_iff`**. Given a uniform design attaining the prescribed multiplicities, the competitors attaining its weight are exactly the designs of the same uniformity and balance. This characterizes all maximizers at those parameters up to their incidence properties; several nonisomorphic designs can have the same parameters.
- **`Configuration.ProjectivePlane.isGreatest_rectangleFree`**. For every finite projective plane of order `q`, the maximum over all rectangle-free matrices on its point and line types is `(q²+q+1)(q+1)`. Its own incidence matrix attains this value. The proof applies to any plane satisfying Mathlib's axioms, including non-Desarguesian planes. Existence at a given numerical order is a separate hypothesis.
- **`IncidenceSystem.IsUniform.replication_eq_div`**. In a uniform design of strength `t` and block size `k ≥ t`, every `u`-point subset, `u ≤ t`, belongs to exactly `l C(v-u,t-u) / C(k-u,t-u)` blocks. The companion multiplication theorem proves exact divisibility. Only the carrier and the set of active block indices need to be finite.
- **`Zarankiewicz.choose_support`**. Pascal's recurrence identifies the first difference of `x ↦ C(x,r+1)` as `C(x,r)`. Monotonicity of this difference gives a lower supporting line at every integer `k`.
- **`Zarankiewicz.sum_choose_eq_sum_codegrees`**. For column neighbourhoods `B i`, count pairs `(A,i)` with `|A|=s` and `A ⊆ B i`. Summing by columns gives the binomial moment of the degrees. Summing by row sets gives their total common-column count. The column index type allows repeated neighbourhoods.
- **`Zarankiewicz.codegree_le_iff_no_rectangle`**. The codegree cap is equivalent to the absence of row and column sets of the specified cardinalities with every incidence present.
- **`Zarankiewicz.roman`**. The forbidden rectangle condition is exactly the requirement that every set of `r+1` rows belong to at most `l` columns. Apply that cap in the double count, then sum the supporting-line inequality over columns.
- **`SimpleGraph.zarankiewicz_roman`**. Apply the incidence bound to a bipartite extremizer for Mathlib's graph-theoretic Zarankiewicz function. A sufficiently large common neighbourhood gives a forbidden graph copy. The sum of column degrees equals the number of edges.
- **`Zarankiewicz.isGreatest_culik`**. For `r ≤ m` and `n ≥ l C(m,r+1)`, the exact maximum is `nr + l C(m,r+1)`. Use `l` copies of every `(r+1)`-set as columns and fill the remaining columns with a fixed `r`-set. The upper bound is Roman's inequality at `k=r`. [Čulík's original paper](https://doi.org/10.4064/ap-3-1-165-168)
- **`Zarankiewicz.isGreatest_fano`**. The exact seven-by-seven result combines the cyclic construction with Roman's inequality at `k=3`.

The matrix theorem fixes the roles of rows and columns. Mathlib's graph function excludes an abstract complete bipartite graph, so a copy in either orientation is forbidden. The implication from graph freeness to the oriented incidence hypothesis suffices for the upper bound, including when the two forbidden part sizes differ. All four size parameters may vary and the addition-only formulas work for empty ground types.

For a small illustration of the equality convention, a rectangle-free two-by-two matrix can have three ones. At `k=2` the bound is `2e+2 ≤ 9`. The three-one matrix attains the integer maximum and still leaves one unit of slack. The equality characterization applies when this slack is zero.

## Reproduction

Use Lean and Mathlib v4.36.0. The manifest pins Mathlib to `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and records its transitive dependencies. From a fresh clone, use `git clone https://github.com/bibek-nagpal/extremal-combinatorics-lean.git` and `cd extremal-combinatorics-lean`. The pinned toolchain is selected automatically by elan. From the project root run

```sh
lake exe cache get Mathlib.Combinatorics.SimpleGraph.Extremal.Zarankiewicz Mathlib.Combinatorics.Enumerative.DoubleCounting Mathlib.Combinatorics.Configuration Mathlib.Combinatorics.Design.Defs Mathlib.Data.Finset.Powerset
lake build
lake env lean Audit.lean
lake lint -- --no-build Zarankiewicz
```

The build treats Lean warnings as errors. The audit inspects declarations by source module, including theorems in Mathlib namespaces. It rejects transitive dependencies outside `propext`, `Classical.choice`, and `Quot.sound`, prints the main theorem signatures, and checks the singleton specialization for Steiner triple systems. The Fano incidence calculation uses kernel reduction.

The project builds and passes its axiom audit on both v4.36.0 and the audited Mathlib snapshot `be2ca7de` using Lean v4.37.0-rc1. Text style checks and the declaration lint driver passed on v4.36.0. The verification record gives reproduction details and the remaining destination-specific review work. [Verification record](VERIFICATION.md)

## Literature and scope of the search

Steven Roman's paper gives the bound for arbitrary rectangle sizes. His parameter for the row count of the forbidden rectangle corresponds to `r+1` above. The Lean statement clears the denominator and retains the integer parameters. [A Problem of Zarankiewicz, J. Combin. Theory Ser. A 18 (1975), 187–198](https://www.sroman.com/matharticles/Zarankiewicz.pdf)

The pinned Mathlib module defines the extremal function, characterizes upper bounds using graph freeness, and compares the function with ordinary extremal numbers. Its bipartite graph API provides both the edge count and the criterion for containing a complete bipartite graph. A source search of the pinned combinatorics library located the extremal function but no declaration of Roman's inequality. The search establishes a gap in that revision with the terms inspected. Global priority remains open. [Extremal function](https://github.com/leanprover-community/mathlib4/blob/v4.36.0/Mathlib/Combinatorics/SimpleGraph/Extremal/Zarankiewicz.lean) · [Bipartite graph API](https://github.com/leanprover-community/mathlib4/blob/v4.36.0/Mathlib/Combinatorics/SimpleGraph/Bipartite.lean)

Other candidate directions included the friendship theorem, already recorded in the Mathlib theorem catalogue, and the matrix-tree theorem, the subject of a separate public formalization project. Rectangular extremal bounds offered a direct extension of a pinned upstream API. [Mathlib theorem catalogue](https://github.com/leanprover-community/mathlib4/blob/v4.36.0/docs/100.yaml) · [Graph matrices project](https://github.com/harryrichman/lean-graph-matrices)

A related Lean project treats exact values for specific parameter tuples using finite witnesses and several upper-bound arguments. Its documentation distinguishes Lean proofs from external proof certificates. [Finite Zarankiewicz closures](https://github.com/dfield/finite-zarankiewicz-closures)

## Further work

The contribution audit records the upstream and external overlaps, proposed PR boundaries, provenance and review requirements. [Contribution audit](CONTRIBUTION.md)

Two independent Mathlib review branches and their proposed PR descriptions are
prepared against the 26 November 2026 upstream snapshot. The packet includes
Bibek Nagpal attribution, the approved Apache-2.0 headers, AI disclosure,
proof-review notes and a community-discussion brief. [Upstream review packet](contributions/README.md)

Future work includes classifying possible positive slack when an integer maximum attains a rounded bound, and transferring plane witnesses to Mathlib's unoriented graph function. The general design parameter theorem can acquire a short `IsDesign` wrapper once the pending Mathlib API settles.

## Registry statement surface

Challenge.lean contains a complete Mathlib-only proof of the selected Roman inequality. Solution.lean proves the identical statement through the substantive project. Run `lake comparator --config comparator.json` on Linux with bubblewrap installed. Windows builds and axiom audits work locally; the sandboxed Comparator check is Linux-specific. The GitHub workflow performs this check on Linux. CI execution status must be checked on the published commit.
