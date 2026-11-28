# Brief for a human-written community discussion

Mathlib's contribution policy requires contributors to write GitHub and Zulip
comments themselves. Use the information below to compose a message in your own
words after personally reviewing the proofs. This file is preparation material.
[Contribution policy](https://leanprover-community.github.io/contribute/index.html)

## Suggested venue and topic

Use the public `#mathlib` Zulip stream, with a topic about finite-design
parameter identities and PR 41802. Keep the initial discussion focused on the
design API and overlap. A later graph-theory discussion can address Roman bounds.

## Facts to communicate

* The proposed result counts blocks through any subset A of size u ≤ t in a
  finite t-wise balanced, k-uniform incidence system. Its equation is
  `r_A C(k-u,t-u) = l C(v-u,t-u)`.
* The implementation uses Mathlib's `IncidenceSystem`, permits duplicate blocks,
  and assumes finite carrier and active block-index sets.
* It uses the same set-based balance equation as the field proposed in #41802.
* The proof counts block/subset flags with existing double-counting and powerset
  lemmas. It adds quotient and divisibility consequences.
* There is substantial Codex involvement, and the code is available for a human
  review. Describe your own level of understanding accurately.
* External Lean work already has pair-design replication equations. The intended
  benefit is the general statement on the Mathlib representation.

## Questions to resolve

* Is a separate `Design/Parameters` file the preferred location?
* Should the explicit balance premise remain independent of #41802, or should
  this become a dependent PR with `IsBalanced`/ `IsDesign` lemmas?
* Is the general parameter argument already developed in ongoing private work?
* Are the proof structure, theorem names and finite-set assumptions suitable
  for upstream review?

## People with directly relevant public work

Thomas Browning (`tb65536`) authored the current design definitions and PR 41802.
Parcly Taxel (`Parcly-Taxel`) reviewed that PR and reported private Skolem
construction work in its approval review. Both are appropriate participants in
a public coordination discussion. The existence of that work warrants checking
for shared parameter infrastructure. [PR 41802](https://github.com/leanprover-community/mathlib4/pull/41802)

Bhavik Mehta coauthored the current design module. Yaël Dillies lists
combinatorics and API design among their review interests. Snir Broshi reviewed
the open KST contribution and lists graph theory among their interests.
These facts suggest relevant expertise. They do not establish availability
or a commitment to review.
[Review team](https://leanprover-community.github.io/teams/reviewers.html) ·
[Design source](https://github.com/leanprover-community/mathlib4/blob/348837d3aa976624060d7c35c183fff587c5a24a/Mathlib/Combinatorics/Design/Defs.lean) ·
[KST contribution](https://github.com/leanprover-community/mathlib4/pull/25841)
