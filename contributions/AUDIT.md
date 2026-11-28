# Final public-source audit

## Snapshot and decision

On 26 November 2026, upstream HEAD was
`348837d3aa976624060d7c35c183fff587c5a24a` and used Lean v4.37.0-rc1.
The new independent review branches are based on this commit.
The design definitions and binomial source relevant to the proposed proofs
have no changes from the previously verified `be2ca7de` snapshot.

Prioritize the general design parameter identity on Mathlib's incidence-system
representation. Prepare the binomial supporting-line theorem independently as
reusable arithmetic infrastructure for the downstream Roman equality theorem.
The substantive claim is missing library functionality on existing definitions.
The underlying mathematics is classical.

## Designs

Mathlib's current `Design/Defs` defines indexed incidence systems and uniformity.
Loogle returned eight declarations mentioning `IncidenceSystem.IsUniform`;
inspection found the definition, constructor, projection and elementary
discrete/indiscrete and finiteness lemmas. The proposed general parameter identity
and lower-strength formula do not occur in that source.

Semantic retrieval for the public classical term “t-design parameter equations”
returned `Finset.card_mul_eq_card_mul` and strongly regular graph parameter
identities. The former is a load-bearing tool in the proposed proof. It counts
any biregular finite relation and does not identify the incidence-system flags
or compute their two degrees. Thus the new argument specializes a general
counting tool and supplies an API for its design application.
[Structural search](https://loogle.lean-lang.org/) ·
[Semantic search](https://leansearch.net/) ·
[Source at the reviewed revision](https://github.com/leanprover-community/mathlib4/blob/348837d3aa976624060d7c35c183fff587c5a24a/Mathlib/Combinatorics/Design/Defs.lean)

PR 41802 is still open at head `ea24ba59f94e26019eac5ea4712e02641884a382`.
Its proposed `IsBalanced` predicate has exactly the shape of our balance
hypothesis. Its patch adds definitions and elementary consequences, including
simplicity of Steiner systems. It does not add the proposed parameter formula.
The reviewer approved the PR and reported private Skolem-construction work.
Private parameter lemmas may overlap. Public evidence cannot resolve this,
so coordination with the participants should precede submission.
[PR files](https://github.com/leanprover-community/mathlib4/pull/41802/files) ·
[Approval and private-work disclosure](https://github.com/leanprover-community/mathlib4/pull/41802#pullrequestreview-6060164271)

The external combinatorial-designs project at
`2f5c3f801e575a535881e8533750779c7074295f` proves the pair-design singleton
replication equation on its own BIBD representation. That case has prior Lean
formalization. Our proposed theorem works for every strength and each smaller
subset on Mathlib's representation and requires only finite active sets.
The quotient and divisibility lemmas are immediate consequences of the new
multiplication identity. Their value is a usable API for design parameters.
[External BIBD parameter proofs](https://github.com/ericwang2004/combinatorial-designs-formalization/blob/2f5c3f801e575a535881e8533750779c7074295f/CombinatorialDesign/Basic.lean) ·
[Classical parameter formula](https://people.math.harvard.edu/~elkies/M165.24/notes.html)

GitHub open-PR searches found no replication-titled contribution. Searches for
design and balance found PR 41802. These searches cover public metadata and
readable patches. They cannot rule out unindexed or private developments.

## Binomial supporting lines

The structural query
`Nat.choose, _ * _ + _ ≤ _ + _ * _` returned zero matching statements.
The equality query
`Nat.choose, _ = _ ↔ _ = _ ∨ _ = _` returned only
`Nat.choose_eq_one_iff`, which concerns a binomial coefficient being one.
Reading the current Choose files found monotonicity and Pascal recurrence
used by the proof. No equivalent supporting-line equality theorem was found.

Open Choose-related contributions include #42820 on Chernoff tail bounds and
#44448 on a Ramsey-related upper bound. They do not claim this supporting-line
criterion. The proposed lemma is elementary and should be reviewed as a small
addition with a concrete downstream use. Its final name and file placement
remain review decisions.
[Chernoff PR](https://github.com/leanprover-community/mathlib4/pull/42820) ·
[Ramsey-related PR](https://github.com/leanprover-community/mathlib4/pull/44448)

## Larger project and community

The KST PR remains open at head `1ed83fcfe430778431dfa20c92663db040a98772`.
Its proof concerns a real-power bound, and its common-neighbour argument overlaps
the graph infrastructure in the standalone project. Roman equality and plane
extremizers are kept downstream while the two smaller independent contributions
are prepared for review. The KST review requests readable proof structure and
references, which informs the proof explanation included in our packet.
[KST review](https://github.com/leanprover-community/mathlib4/pull/25841)

Searches of public Zulip archives found general combinatorics and proof-technique
discussions, with no current design-parameter request identified. The concrete
coordination evidence comes from the open design PR and its reviewer discussion.
The archive coverage is incomplete. The project therefore makes no global
priority claim or claim of a maintainer request for this exact theorem.

Potential reviewers and the human discussion questions are recorded in
`COMMUNITY.md`. The user has approved Bibek Nagpal attribution and Apache-2.0
licensing for these contributions. Codex involvement must be disclosed, and
the human submitter must understand the complete code. Public discussion
comments must be written by that contributor.
[Mathlib contribution policy](https://leanprover-community.github.io/contribute/index.html)
