import Mathlib

def wishpool_target_prop : Prop :=
  ∀ ℓ : ℕ, 6 ≤ ℓ →
    let Color := Fin (ℓ * (ℓ + 2))
    let Family := Fin (ℓ + 2) → Finset Color
    let hits (family : Family) (T : Finset Color) : Prop :=
      ∀ i : Fin (ℓ + 2), ∃ color ∈ family i, color ∈ T
    let minimalHits (family : Family) (T : Finset Color) : Prop :=
      hits family T ∧
        ∀ S : Finset Color, S ⊆ T → S ≠ T → ¬ hits family S
    let admissible (family : Family) : Prop :=
      (∀ i : Fin (ℓ + 2), (family i).card = ℓ) ∧
        (∀ T : Finset Color, hits family T → ℓ ≤ T.card)
    let completes (family : Family) (completion : Finset (Finset Color)) : Prop :=
      (∀ C ∈ completion, C.card = ℓ ∧ ∀ color ∈ C, ∃ i : Fin (ℓ + 2), color ∈ family i) ∧
        (∀ T : Finset Color, minimalHits family T → ∃ C ∈ completion, C ⊆ T)
    let canonical : ℕ :=
      (ℓ ^ ℓ + (ℓ - 2) ^ ℓ - 2 * (ℓ - 1) ^ ℓ) + ℓ * (ℓ - 2) ^ (ℓ - 2)
    IsLeast {n : ℕ | 0 < n ∧
      ∃ (family : Family) (completion : Finset (Finset Color)),
        admissible family ∧ completes family completion ∧ completion.card = n} canonical
