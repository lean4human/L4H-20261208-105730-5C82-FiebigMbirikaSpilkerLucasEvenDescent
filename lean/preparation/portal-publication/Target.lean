import Mathlib.Data.ZMod.Units
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases

/-- The Lucas companion matrix and its inverse for a unit coefficient. -/
def lucasDescentCompanion {m : ℕ} (p : ZMod m) (q : (ZMod m)ˣ) :
    (Matrix (Fin 2) (Fin 2) (ZMod m))ˣ :=
  ⟨!![p, -(q : ZMod m); 1, 0], !![0, 1; -(↑q⁻¹ : ZMod m), ↑q⁻¹ * p], by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two], by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]⟩

/-- The Lucas sequence modulo m, continued backwards by the inverse companion matrix. -/
def lucasDescentU {m : ℕ} (p : ZMod m) (q : (ZMod m)ˣ) (n : ℤ) : ZMod m :=
  (↑(lucasDescentCompanion p q ^ n) : Matrix (Fin 2) (Fin 2) (ZMod m)) 1 0

/-- Conjecture 5.2 under the paper's conventions. For even nonzero p and coprime
    nonzero parameters, the degenerate pairs are (2, 1) and (-2, 1). -/
def wishpool_target_prop : Prop :=
  ∀ (p q : ℤ) (m : ℕ), 0 < m → Even p → Even m →
    ∀ hqm : Int.gcd q (m : ℤ) = 1,
    p ≠ 0 → q ≠ 0 → Int.gcd p q = 1 → ¬ (q = 1 ∧ (p = 2 ∨ p = -2)) →
    ∀ n : ℤ,
      let Q := ZMod.unitOfIsCoprime q (Int.isCoprime_iff_gcd_eq_one.mpr hqm)
      let U := lucasDescentU (p : ZMod m) Q
      U (2 * n) = 0 → U (2 * n + 1) = (↑(Q ^ n) : ZMod m) →
      ∃ e : ℕ, IsLeast {r : ℕ | 0 < r ∧ U r = 0} e ∧
        Xor (U n = 0)
          (U n = ((m / 2 : ℕ) : ZMod m) ∧ Even e ∧
            ∃ c : ℤ, Odd c ∧ n = c * ((e : ℤ) / 2))
