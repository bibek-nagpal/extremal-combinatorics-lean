# Verification record

## Palomar mechanical preflight, 29 November 2026

The complete official reusable workflow passed for source commit
`a7c639d9b083a58e3743c27479ecb1af078c3066` and `comparator.json`.
[Run and downloadable mechanical report](https://github.com/bibek-nagpal/extremal-combinatorics-lean/actions/runs/46240942424)
The report records `status: pass`, with no errors or warnings. It identifies
`PalomarExtremal.roman`, the standard three permitted axioms, and the bundled
NanoDa and verified Con-Ron checkers. All 13 committed Lean files passed the
module-header and line-limit checks. The workflow revision is
`351a8fde2398f75215fc3e4ada37061d0ef4f151`, using `palomar-standard-v1`.
This is mechanical verification; editorial review and registration are separate.

## Standalone publication verification, 28 November 2026

The consolidated proof content at commit
`7fe8c979ac8e13d1330dc431b14486b31794e00c` passed the public Linux workflow.
The run completed the default build, Audit.lean, both registry modules and
Comparator with the configured additional nanoda kernel check enabled.
[Successful run](https://github.com/bibek-nagpal/extremal-combinatorics-lean/actions/runs/46166029966)

The standalone Windows default build also completed successfully (4283 jobs).
The root metadata passed the upstream formalization.yaml JSON schema validator.
Citation and workflow YAML parsed successfully. A separate preservation check
confirmed every original project Lean proof body and both prepared Mathlib patch
files survived consolidation. The committed source is approximately 115 KiB;
dependency caches, local Git worktrees and credentials are excluded.

The Linux workflow exposes the installed Lean toolchain bin directory so that
Comparator can find nanoda_bin. The Solution wrapper preserves the trusted
statement's precise typeclass binder order. The sandboxed Comparator is
Linux-specific. Earlier failed CI attempts are retained in GitHub's history;
the linked run verifies the corrected configuration.

The records below describe the earlier mathematical development and contribution
checks. Library and registry review/submission are separate from repository
publication. Current submission status is recorded in SUBMISSIONS.md.

## Development verification

The checks below completed successfully and were reviewed on 26 November 2026.
The source files in the two build trees were compared by SHA-256 and matched.

| Check | Result |
| --- | --- |
| Default build, Lean/Mathlib v4.36.0 | Passed, warnings treated as errors |
| Build against Mathlib `be2ca7deeab4b502669422006289645bb1a94675`, Lean v4.37.0-rc1 | Passed |
| Transitive axiom audit on both revisions | Passed for 21 project theorem declarations |
| Mathlib text style checker on v4.36.0 | Passed |
| Batteries declaration lint driver on v4.36.0 | Passed |
| Steiner triple system singleton statement check | Passed on both revisions |
| Source scan for proof holes, custom axioms, unsafe declarations and native evaluation | No occurrences in the library sources |

The axiom audit accepts only `propext`, `Classical.choice`, and `Quot.sound`.
It selects declarations by their defining module, which includes project results
placed in `IncidenceSystem`, `Configuration`, and `SimpleGraph` namespaces.
Private helper theorems are included.

## Commands

Run from the project root with the pinned toolchain on PATH.

```powershell
lake build
lake env lean Audit.lean
lake build mathlib/lint-style batteries/runLinter
lake exe lint-style Zarankiewicz
lake lint -- --no-build Zarankiewicz
```

The style executable reports that the optional style-exception file is absent
and treats the exception list as empty. It completed with exit code zero.
The declaration lint driver reported that linting passed.
Pool CI and a Mathlib PR review have additional requirements.

## Upstream compatibility

The original development used an isolated compatibility workspace at `.lake/upstream-check`, excluded from this published repository. Its manifest
pins the audited upstream revision above. Its local toolchain resides in
`.lake/upstream-check/.elan`. The production manifest continues to pin v4.36.0,
which also matches the Lean Pool dependency revision examined in the audit.

To reproduce the upstream comparison from a fresh clone, copy the Lean sources
and Lake configuration into a separate directory, change its Mathlib revision
to the full commit above and its toolchain to `leanprover/lean4:v4.37.0-rc1`,
then run `lake update`, fetch the required cache, build and run `Audit.lean`.
The upstream build was performed one module at a time after concurrent compiler
processes encountered Windows allocation failures. The final compilation and
audit completed successfully.

## Resumption

The verified public entry point imports seven implementation modules.
The graph declarations retain their existing names after moving into
`Zarankiewicz/Graph.lean`.

The next upstream-facing work is review of the design parameter theorem together
with PR 41802's balance API. The matching hypothesis currently appears explicitly
in `replication_mul_choose`. The theorem requires finite carrier and block-index
sets, permits repeated blocks and supports infinite ambient types.
An adopter should compare this interface with the then-current PR before adding
an `IsBalanced` wrapper.

Attribution and Apache-2.0 licensing have been approved and applied. Repeat
destination CI when preparing a library port.
Before a Mathlib submission, a human contributor must understand the statements,
proofs and design choices and use the project's required AI disclosure procedure.
The evidence and proposed contribution boundaries are in `CONTRIBUTION.md`.

The subsequent Mathlib preparation has user approval for Bibek Nagpal attribution
and Apache-2.0 licensing of the proposed contributions. The new Mathlib modules
have the corresponding headers. Their latest-revision validation is recorded
separately in `contributions/VALIDATION.md`.
