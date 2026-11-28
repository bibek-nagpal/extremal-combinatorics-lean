# Submission preparation

Publication of this repository is authorized. Submissions to libraries and
registries require a separate approval.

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
The proposed repository-import text is in contributions/lean-pool-proposal.md.
[Pool contribution guide](https://github.com/LeanPool/lean-pool/blob/main/CONTRIBUTING.md)

## Palomar

The root includes formalization.yaml, Challenge.lean, Solution.lean and
comparator.json. The selected claim is the general Roman inequality.
Challenge imports only Mathlib and contains a complete independent copy of
the checked incidence argument. Solution uses the substantive project theorem.
Both are fully proved, avoiding deliberate proof holes in the public repository.
The Challenge is a trusted statement surface and should receive human review.

Submit the public repository and a full immutable commit SHA together with
comparator.json only after approval. The metadata describes the entire project,
while the selected Comparator claim covers Roman's inequality. Other project
results retain their separate Lean verification and audits.
[Palomar requirements](https://palomar-registry.org/how-to-submit)

## Other destinations

The contributions directory contains two independently applicable Mathlib
patches, proposed descriptions, overlap evidence and a human-discussion brief.
Coordinate with the open design PR participants before submitting.
Reservoir is a suitable package-discovery destination for this Lake project.
Palomar, Lean Pool and Mathlib require substantive review beyond a local build.
No registry or library submission has been made.
[Reservoir](https://reservoir.lean-lang.org/)
