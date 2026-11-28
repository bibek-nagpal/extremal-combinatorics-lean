/-
Copyright (c) 2026 Bibek Nagpal. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Bibek Nagpal
-/
module
public import Zarankiewicz.Incidence
public section
open Finset
namespace PalomarExtremal
/-- Roman's inequality for indexed finite incidence systems. -/
theorem roman {V I : Type*} [Fintype V] [Fintype I] [DecidableEq V]
    (B : I → Finset V) (k r l : ℕ)
    (h : ∀ A : Finset V, A.card = r + 1 → (univ.filter fun i => A ⊆ B i).card ≤ l) :
    (∑ i, (B i).card) * k.choose r + Fintype.card I * k.choose (r + 1) ≤
      (Fintype.card V).choose (r + 1) * l + Fintype.card I * (k * k.choose r) :=
  Zarankiewicz.roman B k r l h
end PalomarExtremal
