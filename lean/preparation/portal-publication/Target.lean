import Mathlib

def HardinA233260Target.normal {n : ℕ} (A : Fin 5 × Fin n → Fin 6) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4) →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 1) ∧
    (A p = 3 →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 2)

def HardinA233260Target.legal {n : ℕ} (A : Fin 5 × Fin n → Fin 6) : Prop :=
  (∃ j : Fin n, j.val = 0 ∧ A (0, j) = 0) ∧
    (∀ (j : Fin n) (h : j.val + 1 < n) (r s : Fin 5),
      (r = s ∨ r.val = s.val + 1) →
      A (r, j) ≠ A (s, ⟨j.val + 1, h⟩) ∧
        (A (r, j)).val + (A (s, ⟨j.val + 1, h⟩)).val ≠ 5) ∧
    HardinA233260Target.normal A

noncomputable def HardinA233260Target.count (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun A : Fin 5 × Fin n → Fin 6 => HardinA233260Target.legal A)).card

def wishpool_target_prop : Prop :=
  ∀ n : ℤ, 11 < n →
    (HardinA233260Target.count n.toNat : ℤ) =
      512 * (HardinA233260Target.count (n - 1).toNat : ℤ) -
      65536 * (HardinA233260Target.count (n - 2).toNat : ℤ) +
      2490368 * (HardinA233260Target.count (n - 3).toNat : ℤ) +
      17825792 * (HardinA233260Target.count (n - 4).toNat : ℤ) -
      2818572288 * (HardinA233260Target.count (n - 5).toNat : ℤ) +
      51539607552 * (HardinA233260Target.count (n - 6).toNat : ℤ) -
      274877906944 * (HardinA233260Target.count (n - 7).toNat : ℤ)
