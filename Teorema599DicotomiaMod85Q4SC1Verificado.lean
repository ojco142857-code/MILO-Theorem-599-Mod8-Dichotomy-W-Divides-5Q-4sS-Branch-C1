import Teorema599DicotomiaMod85Q4SC1

namespace Teorema599DicotomiaMod85Q4SC1Verificado

open CuadradosMagicos3x3.Nivel3

theorem teorema_599_dicotomia_mod8_5Q_4S_c1 (W Q S s : ℤ)
    (hWpos : 0 < W) (hSlo : -Q < S) (hShi : S < Q) (hs : s ^ 2 = 1)
    (hW8 : W % 8 = 1) (hQ8 : Q % 8 = 1) (hS8 : S % 8 = 1)
    (hdvd : W ∣ 5 * Q + 4 * s * S) :
    W = 5 * Q + 4 * s * S ∨ W < Q :=
  dicotomia_mod8_5Q_4S_c1 W Q S s hWpos hSlo hShi hs hW8 hQ8 hS8 hdvd

/-- Motor 1: exclusión de toda igualdad intermedia Q ≤ W < 5Q + 4sS. -/
theorem motor1_exclusion_franja_intermedia (W Q S s : ℤ)
    (hWpos : 0 < W) (hSlo : -Q < S) (hShi : S < Q) (hs : s ^ 2 = 1)
    (hW8 : W % 8 = 1) (hQ8 : Q % 8 = 1) (hS8 : S % 8 = 1)
    (hdvd : W ∣ 5 * Q + 4 * s * S) (hWQ : Q ≤ W) :
    W = 5 * Q + 4 * s * S := by
  rcases dicotomia_mod8_5Q_4S_c1 W Q S s hWpos hSlo hShi hs hW8 hQ8 hS8 hdvd with heq | hlt
  · exact heq
  · omega

/-- Motor 2: testigos positivos de ambas ramas con Q = 9, S = 1, s = 1 (5Q+4S = 49): W = 49 y W = 1 < 9. -/
theorem motor2_testigos_ambas_ramas :
    ((49 : ℤ) % 8 = 1 ∧ (9 : ℤ) % 8 = 1 ∧ (1 : ℤ) % 8 = 1 ∧ 5 * (9 : ℤ) + 4 * 1 * 1 = 49) ∧
    ((1 : ℤ) < 9 ∧ (1 : ℤ) ∣ 49) := by
  refine ⟨by omega, by omega, by exact one_dvd 49⟩

/-- Motor 3: ventana estricta Q < 5Q + 4sS < 9Q. -/
theorem motor3_ventana_estricta (Q S s : ℤ) (hSlo : -Q < S) (hShi : S < Q) (hs : s ^ 2 = 1) :
    Q < 5 * Q + 4 * s * S ∧ 5 * Q + 4 * s * S < 9 * Q := by
  have hs_cases : s = 1 ∨ s = -1 := by
    have : (s - 1) * (s + 1) = 0 := by linarith [hs]
    rcases mul_eq_zero.mp this with h1 | h2 <;> omega
  rcases hs_cases with rfl | rfl <;> constructor <;> linarith

theorem teorema_maestro_599 :
    (∀ W Q S s : ℤ, 0 < W → -Q < S → S < Q → s ^ 2 = 1 → W % 8 = 1 → Q % 8 = 1 → S % 8 = 1 →
      W ∣ 5 * Q + 4 * s * S → W = 5 * Q + 4 * s * S ∨ W < Q) ∧
    (∀ Q S s : ℤ, -Q < S → S < Q → s ^ 2 = 1 → Q < 5 * Q + 4 * s * S ∧ 5 * Q + 4 * s * S < 9 * Q) :=
  ⟨teorema_599_dicotomia_mod8_5Q_4S_c1, motor3_ventana_estricta⟩

#print axioms teorema_599_dicotomia_mod8_5Q_4S_c1
#print axioms motor1_exclusion_franja_intermedia
#print axioms motor2_testigos_ambas_ramas
#print axioms motor3_ventana_estricta
#print axioms teorema_maestro_599

end Teorema599DicotomiaMod85Q4SC1Verificado
