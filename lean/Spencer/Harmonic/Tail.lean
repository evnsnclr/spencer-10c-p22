import Spencer.Harmonic.Panel

/-!
# Continuation beyond the final knot

Hold the selector and the Fourier weight fixed. The scalar price cannot
decrease once the quadratic tangent dominates the linear tail of Q.
-/
noncomputable section
open Real Set
namespace Spencer.Harmonic.Rule

variable {P : Rule} {B : Strips}
variable {x c r η T t t' H a T₀ t₀ T₁ t₁ h₀ h₁ k : ℝ}

lemma K_mono (h : Regular P) (T : ℝ) (ht : t ≤ t') : P.K T t ≤ P.K T t' :=
  sub_le_sub_right (mul_le_mul_of_nonneg_left
    (add_le_add (mul_le_mul_of_nonneg_left ht (mul_nonneg zero_le_two h.A_pos.le)) le_rfl)
    h.α_pos.le) _

lemma H_tail (h : Regular P) (ht : t ≤ t')
    (hk : k ≤ 2*P.A*t+P.μ-T/P.α)
    (hQ : P.Q t' = P.Q t+k*(t'-t)) :
    P.H T t ≤ P.H T t' := by
  unfold H
  rw [hQ]
  have hp := mul_le_mul_of_nonneg_right hk (sub_nonneg.mpr ht)
  simp only [div_eq_mul_inv] at hp ⊢
  linarith only [hp,mul_nonneg h.A_pos.le (sq_nonneg (t'-t))]

lemma Check.tail (test : P.Check T t η H x c r)
    (h : Regular P) (ht : t ≤ t') (hη : η ∈ Icc (0:ℝ) (1/2))
    (hx : x ∈ Ico (0:ℝ) 1) (hc : |c| ≤ 1) (hr : r ∈ Icc (0:ℝ) 1) :
    P.Check T t' η H x c r := by
  refine le_trans (mix_mono (h.resource x hx) hη hr (P.plus_positive T t' x c).le
    (minus_positive h T t' c hx).le ?_ ?_) test
  · unfold plus
    refine exp_le_exp.mpr <| sub_le_sub_right (sub_le_sub_left ?_ _) _
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (K_mono h T ht) (sub_nonneg.mpr (abs_le.mp hc).2))
      (sub_nonneg.mpr hx.2.le)
  · unfold minus
    refine mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_)
      (mul_nonneg (sub_nonneg.mpr hx.2.le) (h.V_pos x ⟨hx.1,hx.2.le⟩).le)
    refine sub_le_sub_right (sub_le_sub_left ?_ _) _
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (K_mono h T ht)
        (show 0 ≤ 1+c by linarith only [(abs_le.mp hc).1]))
      (show 0 ≤ 1+x by linarith only [hx.1])

theorem Panel.tail (panel : P.Panel B a T₀ t₀ T₁ t₁ η h₀ h₁)
    (h : Regular P) (cover : Cover B)
    (hk : k ≤ 2*P.A*t₁+P.μ-T₁/P.α)
    (hQ : P.Q t = P.Q t₁+k*(t-t₁)) (ht : t₁ ≤ t) : P.Selected t := by
  have hH : h₁ ≤ P.H T₁ t :=
    (panel.right_bound.trans (sub_le_self _ (P.loss_nonneg _ _ _ _ _))).trans
      (H_tail h ht hk hQ)
  have hc := panel.right.sharp.cosine panel.right.K_lower (lam_regular h).le panel.eta
  refine ⟨T₁,η,panel.eta,panel.right.h_lower.trans hH,hc.mono (K_mono h T₁ ht),?_⟩
  intro x hx c hac
  obtain ⟨⟨r,R⟩,hm,hrc,hr,hR⟩ := cover |c| ⟨abs_nonneg _,hac⟩
  have hrr : r ∈ Icc (0:ℝ) 1 := ⟨hr,hrc.1.trans hac⟩
  have h1 := EndCheck.check h panel.right panel.eta hx hrc hr hR hm
  exact ⟨r,⟨hr,hrc.1⟩,(h1.tail h ht panel.eta hx hac hrr).relax hH⟩

end Spencer.Harmonic.Rule
