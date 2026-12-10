import Mathlib

private abbrev HardinA233125Row := Fin 4 → Fin 6

private def hardinA233125Prior {n : ℕ} (f : Fin n → HardinA233125Row)
    (i : Fin n) (j : Fin 4) (d : Fin 6) : Prop :=
  ∃ r k, (r < i ∨ r = i ∧ k < j) ∧ f r k = d

private def hardinA233125Normal {n : ℕ} (seen : Bool × Bool)
    (f : Fin n → HardinA233125Row) : Prop :=
  ∀ i j, ((f i j = 2 ∨ f i j = 3 ∨ f i j = 4) →
    seen.1 = true ∨ hardinA233125Prior f i j 1) ∧
    (f i j = 3 → seen.2 = true ∨ hardinA233125Prior f i j 2)

private def hardinA233125Horizontal (c : HardinA233125Row) : Prop :=
  ∀ j : Fin 3, c j.castSucc ≠ c j.succ ∧ (c j.castSucc).val + (c j.succ).val ≠ 5

private def hardinA233125Vertical (c d : HardinA233125Row) : Prop :=
  ∀ j : Fin 4, c j ≠ d j ∧ (c j).val + (d j).val ≠ 5

private def hardinA233125Legal {n : ℕ} (A : Fin n × Fin 4 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
    (∀ i, hardinA233125Horizontal (fun j => A (i, j))) ∧
    (∀ (i : Fin n) (h : i.val + 1 < n),
      hardinA233125Vertical (fun j => A (i, j)) (fun j => A (⟨i.val + 1, h⟩, j))) ∧
    hardinA233125Normal (false, false) (fun i j => A (i, j))

/-- Count the arrays with an upper-left entry equal to zero.
The two initial flags record that neither 1 nor 2 was seen before the scan.
Height zero contributes no arrays. -/
noncomputable def hardinA233125Count (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun A : Fin n × Fin 4 → Fin 6 => hardinA233125Legal A)).card

open PowerSeries in
/-- The empirical ordinary generating function in OEIS A233125, with its denominator cleared. -/
def wishpool_target_prop : Prop :=
  (1 - 16 * X) * (1 - 144 * X + 3840 * X ^ 2 - 24576 * X ^ 3) *
      (PowerSeries.mk fun n => (hardinA233125Count n : ℤ)) =
    X * (10 - 704 * X + 14336 * X ^ 2 - 81920 * X ^ 3)
