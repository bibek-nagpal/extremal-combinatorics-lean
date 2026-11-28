module

import all Mathlib.Combinatorics.Design.Parameters
import Batteries.Tactic.Lint
import Lean.Util.CollectAxioms

open Lean Batteries.Tactic.Lint in
run_cmd Lean.Elab.Command.liftCoreM <| Lean.Meta.MetaM.run' do
  let env ← getEnv
  let allowed := #[``propext, ``Classical.choice, ``Quot.sound]
  let checks ← getChecks (slow := true) (runOnly := none) (runAlways := none)
  let mut count : Nat := 0
  let mut namedCount : Nat := 0
  for (name, info) in env.constants.toList do
    let some idx := env.getModuleIdxFor? name | continue
    unless env.header.moduleNames[idx.toNat]! == `Mathlib.Combinatorics.Design.Parameters do
      continue
    if info.isTheorem || info.isAxiom then
      let extra := (← collectAxioms name).filter fun a => !allowed.contains a
      unless extra.isEmpty do throwError "{name} depends on unexpected axioms {extra}"
      for check in checks do
        if let some message ← check.test name then
          throwError "{check.name}: {name}: {message}"
      count := count + 1
      unless env.isAutoDecl name do namedCount := namedCount + 1
  unless namedCount == 4 do throwError "Expected four named parameter theorems, found {namedCount}"
  logInfo m!"Axiom audit and {checks.size} declaration linters passed for {count} theorems."

#check IncidenceSystem.IsUniform.replication_mul_choose
#check IncidenceSystem.IsUniform.replication_eq_div
#check IncidenceSystem.IsUniform.replication_dvd
#check IncidenceSystem.IsUniform.choose_dvd_choose_mul

/-- The ambient point and block types can both be infinite. -/
example (d : IncidenceSystem ℕ ℕ) [Finite d.carrier] [Finite d.blockSet]
    (uniform : d.IsUniform 3)
    (balanced : ∀ S : Set ℕ, S ⊆ d.carrier → S.ncard = 2 →
      {i ∈ d.blockSet | S ⊆ d.block i}.ncard = 1)
    (p : ℕ) (hp : p ∈ d.carrier) :
    {i ∈ d.blockSet | p ∈ d.block i}.ncard * 2 = d.carrier.ncard - 1 := by
  simpa using uniform.replication_mul_choose balanced ({p} : Set ℕ)
    (by simpa using hp) (by simp)

/-- The empty-set specialization gives the number of active blocks. -/
example {V I : Type*} (d : IncidenceSystem V I) [Finite d.carrier] [Finite d.blockSet]
    {k t l : ℕ} (uniform : d.IsUniform k)
    (balanced : ∀ S : Set V, S ⊆ d.carrier → S.ncard = t →
      {i ∈ d.blockSet | S ⊆ d.block i}.ncard = l) :
    d.blockSet.ncard * k.choose t = d.carrier.ncard.choose t * l := by
  simpa using uniform.replication_mul_choose balanced ∅ (Set.empty_subset _) (by simp)
