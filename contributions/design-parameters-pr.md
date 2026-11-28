# Proposed title

feat(Combinatorics/Design): parameter identities for finite uniform incidence systems

# Proposed description

For a finite uniform incidence system whose every t-subset belongs to exactly
l blocks, count the blocks containing an arbitrary subset A of at most t points.
The parameter identity is

```text
number_of_blocks_through_A * choose(k - |A|, t - |A|)
  = l * choose(v - |A|, t - |A|).
```

This adds the multiplication identity, its quotient form when t ≤ k, and the
associated necessary divisibility conditions for subsets and numerical parameters in
`Mathlib.Combinatorics.Design.Parameters`. It applies to finite carrier and
active index sets inside arbitrary ambient types and permits repeated blocks.
The empty-set and singleton specializations give the block count and point
replication parameters.

The balance hypothesis is stated explicitly using the existing `IncidenceSystem`
and `IsUniform` API. It has the same shape as the proposed `IsBalanced.balanced`
field in #41802. No declarations from that PR are required. If the PR merges
before this contribution is reviewed, the statements can be adapted to its
balance predicate.

The proof double-counts pairs consisting of a block through A and a t-subset
between A and that block. It reuses `Finset.card_mul_eq_card_mul` and
`Finset.card_filter_powersetCard_subset`. The division corollary uses positivity
of the denominator.

The formula is classical. A public external Lean design library already has
the singleton specialization for pair designs in its own BIBD representation.
The contribution supplies arbitrary-strength, arbitrary-subset parameter
identities on Mathlib's existing representation.

---

OpenAI Codex generated
and revised the statements, Lean proofs and this proposed description, performed
public-source overlap searches, and ran local builds and axiom/linter checks.
The code is substantially AI-generated and needs the `LLM-generated` label.

The accompanying local audit exercises the full type signature, singleton
specialization and transitive axiom dependencies. Final validation results
are recorded in the review packet.

# Author review notes

Bibek Nagpal attribution and Apache-2.0 licensing have been approved by the user.
Personally review the statements, proofs, generality and file placement before
using the proposed description. Confirm the private-work coordination point
with the design PR participants and replace the local validation reference
above with the actual checks you ran.
