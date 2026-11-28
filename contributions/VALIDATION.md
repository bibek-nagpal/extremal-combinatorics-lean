# Validation on the reviewed Mathlib snapshot

Base commit `348837d3aa976624060d7c35c183fff587c5a24a`.
Toolchain `leanprover/lean4:v4.37.0-rc1`.

## Proof and declaration checks

Both modules passed their ordinary Lake build with Mathlib's standard linter
configuration. The additional audits load full implementations with
`import all`, select constants by their source module, and check the complete
transitive axiom set against `propext`, `Classical.choice`, and `Quot.sound`.
They run all 15 registered default declaration linters, including slow checks.

| Contribution | Named results checked | Total theorem declarations, including generated helpers |
| --- | --- | --- |
| Design parameters | Four public theorems | 14 |
| Binomial supporting lines | Two public theorems and one private helper | 20 |

Both complete axiom and declaration-linter audits passed.
The design audit also checks the empty-set specialization and the singleton
replication equation with ambient types `ℕ` and `ℕ`.
The binomial audit checks degenerate cases where the equality hypotheses matter.
Library sources contain no proof holes, custom axioms or unsafe declarations.

## Patch checks

Both branches passed the official `mk_all --check` and `lint-style` executables
from the reviewed revision. The style checker used the repository's linter
configuration, including its repository-wide import/header and script checks.
No linter exceptions or configuration changes were added.

Each patch was checked against a separate baseline Git index populated from the
base commit. Both passed `git apply --cached --check` independently.
Each working tree also passed `git diff --check`.

| Patch | SHA-256 |
| --- | --- |
| `design-parameters.patch` | `F872D12810BFDEBDACCA02DAAAADE3FC3D23FCD1C8D49370AE9F1D421FBAE330` |
| `choose-support.patch` | `2EC8433F627781A51F0103E75010728B2AFF40BC95378F4210721853EED0E774` |

## Reproduction

In a fresh Mathlib checkout at the base commit, apply one patch and fetch the
Mathlib build cache. With the pinned toolchain on PATH, run the corresponding
`Verify.ps1` invocation from this packet.

Use an LF checkout, for example by cloning with `git -c core.autocrlf=false clone`.
For an existing Windows checkout, run `lake exe mk_all` once before the check
to normalize the generated import lists. This version of that generator returns
the number of updated files as its exit code, so a nonzero generation result
should be followed by `lake exe mk_all --check`. In the prepared checkouts,
normalizing six aggregators produced no additional Git content changes.
The style checker also required the checked baseline dependency files to use LF.
Restoring those files to their tracked LF contents produced no Git content
changes. Both final style invocations exited with code zero.

```powershell
./contributions/Verify.ps1 -Contribution design-parameters -MathlibDirectory /path/to/mathlib
./contributions/Verify.ps1 -Contribution choose-support -MathlibDirectory /path/to/another/mathlib
```

The script builds the proposed module, runs the statement/axiom/linter audit,
checks generated imports and runs Mathlib's text-style checker and Git's
whitespace check. The two patches are independent and should each be checked
on a separate baseline checkout.

Local checks cover the new modules and their dependency closure. Full Mathlib
CI and human review are destination requirements.
