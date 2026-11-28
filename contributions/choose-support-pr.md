# Proposed title

feat(Data/Nat/Choose): supporting-line bound and equality for binomial coefficients

# Proposed description

Add a supporting-line inequality for the sequence `x ↦ x.choose (r + 1)`
using natural-number arithmetic,

```text
x * choose(k,r) + choose(k,r+1)
  ≤ choose(x,r+1) + k * choose(k,r).
```

It holds for all natural x, k and r. If 0 < r and r ≤ k, equality holds exactly
when x = k or x = k + 1. These two hypotheses are needed because the sequence
has additional flat regions when the lower binomial index exceeds the degree,
and r = 0 gives a linear sequence.

The proof uses Pascal's recurrence and monotonicity of binomial coefficients.
It has no dependence on real analysis. The new module imports only
`Mathlib.Data.Nat.Choose.Basic`.

A downstream use is the sharp integer family of Roman bounds for forbidden
rectangles, where the equality criterion characterizes the allowed column
degrees. The module's placement and theorem names are proposed for review.

---

OpenAI Codex generated
and revised these statements, Lean proofs and this proposed description, and
performed structural theorem searches and local verification.
The code is substantially AI-generated and needs the `LLM-generated` label.

The accompanying local audit checks the equality hypotheses, a degenerate
flat case, and transitive axiom dependencies. Final validation results are
recorded in the review packet.

# Author review notes

Bibek Nagpal attribution and Apache-2.0 licensing have been approved by the user.
Personally review the statements and proof, including the two equality
hypotheses, before using the proposed description. Confirm the proposed file
placement and replace the local validation reference above with the actual
checks you ran.
