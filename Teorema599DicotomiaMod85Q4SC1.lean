import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Lean.Elab.Tactic.Omega


/-!
# Prelogro — Teorema #599 de MILO (dicotomia_mod8_5Q_4S_c1)
Origen: `FORMAL_N3/AuditoriaSeccion8_11.lean` (L79–L112).
Generado automáticamente sin cuota de IA por `PRUEBAS/preparar_prelogros_milo.py`.
-/

namespace CuadradosMagicos3x3.Nivel3

/-- Dicotomía módulo 8 para W ∣ (5*Q + 4*s*S): o bien W = 5*Q + 4*s*S (> Q), o bien W < Q. -/
theorem dicotomia_mod8_5Q_4S_c1
    (W Q S s : ℤ)
    (hWpos : 0 < W)
    (hSlo : -Q < S)
    (hShi : S < Q)
    (hs : s ^ 2 = 1)
    (hW8 : W % 8 = 1)
    (hQ8 : Q % 8 = 1)
    (hS8 : S % 8 = 1)
    (hdvd : W ∣ 5 * Q + 4 * s * S) :
    W = 5 * Q + 4 * s * S ∨ W < Q := by
  have hs_cases : s = 1 ∨ s = -1 := by
    have : (s - 1) * (s + 1) = 0 := by linarith [hs]
    rcases mul_eq_zero.mp this with h1 | h2 <;> omega
  rcases hdvd with ⟨u, hu⟩
  have hQpos : 0 < Q := by omega
  have hpos_val : Q < 5 * Q + 4 * s * S ∧ 5 * Q + 4 * s * S < 9 * Q := by
    rcases hs_cases with rfl | rfl <;> constructor <;> linarith
  have hupos : 0 < u := by
    by_contra hle
    have h0 : W * u ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hWpos) (by omega)
    linarith only [h0, hu, hpos_val.1, hQpos]
  have hmod : (W * u) % 8 = 1 := by
    rcases hs_cases with rfl | rfl <;> omega
  have hu8 : u % 8 = 1 := by
    have h1 : (W * u) % 8 = ((W % 8) * (u % 8)) % 8 := Int.mul_emod W u 8
    rw [hW8, one_mul, Int.emod_emod] at h1
    omega
  by_cases hu1 : u = 1
  · left; rw [hu, hu1, mul_one]
  · right
    have huge : 9 ≤ u := by omega
    have h1 : W * 9 ≤ W * u := mul_le_mul_of_nonneg_left huge (le_of_lt hWpos)
    linarith only [h1, hu, hpos_val.2]

end CuadradosMagicos3x3.Nivel3
