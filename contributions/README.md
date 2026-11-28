# Proposed Mathlib contributions

Prepared for Bibek Nagpal on 26 November 2026. External library submission requires approval.

The archived review branches were based on Mathlib
`348837d3aa976624060d7c35c183fff587c5a24a`, the upstream HEAD fetched during
this preparation. Its toolchain is Lean v4.37.0-rc1.

| Priority | Local branch | Proposed addition |
| --- | --- | --- |
| First | `codex/design-parameters` | `Mathlib/Combinatorics/Design/Parameters.lean` |
| Second | `codex/choose-support` | `Mathlib/Data/Nat/Choose/Support.lean` |

The original development checkouts are excluded from this standalone repository. Recreate each review branch by applying its patch to a fresh Mathlib checkout at the pinned base.
Each changes its own new module and the corresponding import in `Mathlib.lean`.
The patches have independent mathematical dependencies and can be reviewed in
either order. Each uses existing Mathlib definitions throughout.

Both builds, full theorem axiom/declaration-linter audits, generated-import
checks, text-style checks and independent patch-application checks passed.
The portable patches are the durable deliverables. The original local worktrees reused
Git metadata and build caches beneath `.lake`, so retain the exported patches
before cleaning that build area.

The user approved Apache-2.0 for these contributions and requested Bibek Nagpal
in the Authors field. Each new module has that header and uses Mathlib's
existing LICENSE. The implementations were generated and revised with OpenAI
Codex. The proposed PR descriptions disclose this provenance.

## Review packet

* `AUDIT.md` records the final public-source comparison and coordination risks.
* `design-parameters-pr.md` and `choose-support-pr.md` contain proposed titles,
  descriptions and proof explanations for a human contributor to review.
* `COMMUNITY.md` supplies the facts and questions for a human-written Zulip
  discussion. Mathlib's policy requires contributors to write public comments
  in their own words.
* The branch-specific audit files exercise theorem statements and check
  transitive axiom dependencies. They are local validation material.
* `VALIDATION.md` records the completed checks and patch hashes.
* `design-parameters.patch` and `choose-support.patch` are independently
  applicable to the reviewed base commit.

Before opening either PR, the human contributor should read every statement
and proof, resolve the coordination questions, and verify the proposed
description in their own judgment. Submission approval does not replace that
review. The `LLM-generated` label is required for the substantial AI involvement.

No remote branches, PRs or public messages have been created by this preparation.
