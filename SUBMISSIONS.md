# Submission preparation

The maintainer authorized Lean Pool and Palomar submissions on 29 November
2026. Mathlib submission is deferred. No acceptance or registration is implied
by a submission.

## Lean Pool

The repository-proposal route can identify this public repository and a pinned
commit. The existing Mathlib v4.36.0 pin matches the Pool dependency examined
on 28 November 2026. The current Pool toolchain was also v4.36.0.
Recheck the destination pin before submission.
The library has Apache-2.0 headers, AI provenance, a public aggregate module,
verified results and axiom audits.

A content PR additionally requires a LeanPool namespace/module-path adaptation,
an Imports module, a project card and the Pool's complete CI checks. Preserve
existing public theorem names where possible through wrappers during that port.
Those destination-specific changes belong in a separate checkout after the
maintainers confirm fit. Global novelty and acceptance remain review questions.
The repository proposal can summarize the results listed in README.md and cite
AI_DISCLOSURE.md and the verification records.
The repository proposal was submitted as
[Lean Pool issue 1080](https://github.com/LeanPool/lean-pool/issues/1080), selecting
commit `a7c639d9b083a58e3743c27479ecb1af078c3066`.
The submitted text is in contributions/lean-pool-proposal.md.
Accepted and imported through [PR 1085](https://github.com/LeanPool/lean-pool/pull/1085),
merged on 29 November 2026 as `02d8d044b2bb3cab70f902df0ee53842887253f7`.
The Pool's `LeanPool/projects/zarankiewicz.yaml` credits Bibek Nagpal, records
AI provenance and marks the project verified. The maintainer port includes
API and performance improvements; the standalone sources remain preserved.
[Pool contribution guide](https://github.com/LeanPool/lean-pool/blob/main/CONTRIBUTING.md)

## Palomar

The root includes formalization.yaml, Challenge.lean, Solution.lean and
comparator.json. The selected claim is the general Roman inequality.
Challenge imports only Mathlib and contains a complete independent copy of
the checked incidence argument. Solution uses the substantive project theorem.
Both are fully proved, avoiding deliberate proof holes in the public repository.
The Challenge is a trusted statement surface and should receive human review.

The maintainer confirmed commit
`a7c639d9b083a58e3743c27479ecb1af078c3066`, root configuration `comparator.json`,
and their relationship as responsible author or maintainer.
The full official mechanical preflight is
[run 46240942424](https://github.com/bibek-nagpal/extremal-combinatorics-lean/actions/runs/46240942424).
The downloaded mechanical report records `status: pass`, no errors and no
warnings. The reusable verifier is pinned to
`351a8fde2398f75215fc3e4ada37061d0ef4f151`; its caller is committed separately
from the immutable mathematical snapshot.
The metadata describes the entire project,
while the selected Comparator claim covers Roman's inequality. Other project
results retain their separate Lean verification and audits.
Palomar intake was completed on 29 November 2026 as submission `3fg1xin59q90`.
Palomar's own [verification run](https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/46241660577)
completed successfully. The editorial review is available (`review-ready`).
After seeing the review, the maintainer approved permanent registration on
29 November 2026. The registration endpoint acknowledged that request, and
the submission history records it. Registration completed on 29 November 2026.
The public entry is [PALOMAR-2026-11-29-000064, version 1](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-29-000064&version=1).
This was confirmed from the submission API and public registry record on
1 December 2026. The selected verified claim is `PalomarExtremal.roman`;
registration covers that Comparator claim rather than independently checking
every theorem described in the project abstract. The automated editorial
review identified no blocking problems and no warnings. Registration is a
registry record, not journal acceptance or human peer review.
The agent authentication artifacts were removed after successful verification.
The submission credential is stored locally using Windows account encryption
under the ignored `.lake` directory; it is absent from the public repository.
Credentials and private review material must not be committed to this repository
before registration. Registration consent applies to the exact review shown
to the maintainer; a changed review requires renewed approval.
[Palomar requirements](https://palomar-registry.org/how-to-submit)

## Other destinations

The contributions directory contains two independently applicable Mathlib
patches, proposed descriptions, overlap evidence and a human-discussion brief.
Coordinate with the open design PR participants before submitting.
Reservoir is a suitable package-discovery destination for this Lake project.
Palomar, Lean Pool and Mathlib require substantive review beyond a local build.
Lean Pool review and Palomar preparation are tracked above.
[Reservoir](https://reservoir.lean-lang.org/)
