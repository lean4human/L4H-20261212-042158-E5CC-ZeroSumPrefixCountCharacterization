import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let annihilates (a : ℕ → ℤ) (p : Polynomial ℤ) : Prop :=
    ∀ n, ∑ j ∈ p.support, p.coeff j * a (n + j) = 0
  let minimalCharacteristic (a : ℕ → ℤ) (p : Polynomial ℤ) : Prop :=
    p.Monic ∧ annihilates a p ∧
      ∀ q : Polynomial ℤ, q.Monic → annihilates a q → p.natDegree ≤ q.natDegree
  let sourceCount (a : ℕ → ℤ) (D : Finset ℤ) (n : ℕ) : ℕ := by
    classical
    exact Fintype.card {d : Fin n → ↥D // ∑ i, (d i : ℤ) * a i = 0}
  let countRecurrence (s : ℕ → ℕ) : Prop :=
    ∃ k : ℕ, 0 < k ∧ ∃ c : Fin k → ℂ, ∃ N : ℕ, ∀ n ≥ N,
      (s (n + k + 1) : ℂ) = ∑ i : Fin k, c i * (s (n + i + 1) : ℂ)
  let rootConditions (p : Polynomial ℤ) : Prop :=
    let q := p.map (Int.castRingHom ℂ)
    (∀ z : ℂ, q.IsRoot z → ‖z‖ ≠ 1) ∧
    (∀ z : ℂ, q.IsRoot z → 1 < ‖z‖ → q.rootMultiplicity z = 1) ∧
    (∀ z w : ℂ, q.IsRoot z → q.IsRoot w → 1 < ‖z‖ → 1 < ‖w‖ →
      ∃ k : ℕ, 0 < k ∧ (z / w) ^ k = 1)
  ∀ (a : ℕ → ℤ) (p : Polynomial ℤ), (∀ n, 0 < a n) → minimalCharacteristic a p →
    ((∀ D : Finset ℤ, countRecurrence (sourceCount a D)) ↔ rootConditions p)
