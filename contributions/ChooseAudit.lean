module

import all Mathlib.Data.Nat.Choose.Support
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
    unless env.header.moduleNames[idx.toNat]! == `Mathlib.Data.Nat.Choose.Support do continue
    if info.isTheorem || info.isAxiom then
      let extra := (← collectAxioms name).filter fun a => !allowed.contains a
      unless extra.isEmpty do throwError "{name} depends on unexpected axioms {extra}"
      for check in checks do
        if let some message ← check.test name then
          throwError "{check.name}: {name}: {message}"
      count := count + 1
      unless env.isAutoDecl name do namedCount := namedCount + 1
  unless namedCount == 3 do throwError "Expected two public theorems and a helper, found {namedCount}"
  logInfo m!"Axiom audit and {checks.size} declaration linters passed for {count} theorems."

#check Nat.choose_support
#check Nat.choose_support_eq_iff

/-- At r = 0 every point lies on the supporting line. -/
example (x k : ℕ) :
    x * k.choose 0 + k.choose 1 = x.choose 1 + k * k.choose 0 := by simp

/-- Below the positive binomial range, the equality set can be larger. -/
example : 0 * Nat.choose 1 3 + Nat.choose 1 4 =
    Nat.choose 0 4 + 1 * Nat.choose 1 3 := by decide
