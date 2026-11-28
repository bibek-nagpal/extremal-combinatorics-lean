/-
Copyright (c) 2026 Bibek Nagpal. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Bibek Nagpal
-/
module

import Zarankiewicz
import Lean.Util.CollectAxioms

/-! Run with `lake env lean Audit.lean` to display the main declarations and
reject any project theorem depending on axioms outside Mathlib's usual foundations. -/

open Lean in
run_cmd do
  let env ← getEnv
  let allowed := #[``propext, ``Classical.choice, ``Quot.sound]
  let mut count : Nat := 0
  for (name, info) in env.constants.toList do
    let some idx := env.getModuleIdxFor? name | continue
    unless `Zarankiewicz == env.header.moduleNames[idx.toNat]!.getRoot do continue
    if info.isTheorem || info.isAxiom then
      let extra := (← collectAxioms name).filter fun a => !allowed.contains a
      unless extra.isEmpty do throwError "{name} depends on unexpected axioms {extra}"
      count := count + 1
  if count == 0 then throwError "No project theorems found"
  logInfo m!"Checked transitive axiom dependencies of {count} project declarations."

#check Zarankiewicz.roman_eq_iff
#check Zarankiewicz.sum_card_le_of_design
#check Zarankiewicz.sum_card_eq_design_iff
#check Configuration.ProjectivePlane.isGreatest_rectangleFree
#check IncidenceSystem.IsUniform.replication_mul_choose
#check IncidenceSystem.IsUniform.replication_eq_div

/-- Statement check at the parameters of a Steiner triple system. -/
example {V I : Type*} (d : IncidenceSystem V I) [Finite d.carrier] [Finite d.blockSet]
    (h₃ : d.IsUniform 3) (h₂ : ∀ S : Set V, S ⊆ d.carrier → S.ncard = 2 →
      {i ∈ d.blockSet | S ⊆ d.block i}.ncard = 1) (p : V) (hp : p ∈ d.carrier) :
    {i ∈ d.blockSet | p ∈ d.block i}.ncard * 2 = d.carrier.ncard - 1 := by
  simpa using h₃.replication_mul_choose h₂ ({p} : Set V) (by simpa using hp) (by simp)

#print axioms Zarankiewicz.choose_support
#print axioms Zarankiewicz.sum_choose_eq_sum_codegrees
#print axioms Zarankiewicz.codegree_le_iff_no_rectangle
#print axioms Zarankiewicz.roman
#print axioms Zarankiewicz.isGreatest_culik
#print axioms Zarankiewicz.fano_pair
#print axioms Zarankiewicz.isGreatest_fano
#print axioms SimpleGraph.card_commonColumns_le
#print axioms SimpleGraph.sum_card_columnRows
#print axioms SimpleGraph.zarankiewicz_roman
