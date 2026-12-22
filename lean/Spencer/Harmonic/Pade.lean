import Spencer.Harmonic.Discount

/-!
# Normalized strip checks

The arithmetic layer supplies the logarithm majorant at the actual branch
sum. This module avoids any division by the distance to the boundary in
the final scalar expression.
-/
noncomputable section
open Real Set
namespace Spencer.Harmonic

lemma excess_log {z m w : ℝ} (hz : 0 < z) (hm : 0 < m) (hw : 0 < 1+z*w)
    (hpade : log (1+z*w) ≤ z*w*(6+z*w)/(6+4*(z*w))) :
    log (1+z*w)/(z*m) ≤ w*(6+w*z)/(m*(6+4*(w*z))) := by
  refine (div_le_div_of_nonneg_right hpade (mul_pos hz hm).le).trans ?_
  have h0 : 0 < 6+4*(w*z) := by linarith only [hw]
  have h1 : 0 < 6+4*(z*w) := by linarith only [hw]
  apply le_of_eq
  rw [div_div, div_eq_div_iff (mul_ne_zero h1.ne' (mul_pos hz hm).ne') (mul_pos hm h0).ne']
  ring

/-- Scalar strip test with the logarithms of the two-atom mixture removed.
The hypotheses are exact identities in the scaled variables of the interval
checker. The weight of the negative sign is z times b. -/
theorem Rule.check_of_excess {P : Rule} {T t x c r η H m b w g D y : ℝ}
    (hx : x < 1) (hm : 0 < m) (hρ : P.ρ x = z x*m)
    (hr : r ∈ Icc (0:ℝ) 1) (hη : 0 ≤ η)
    (hb : 0 ≤ b) (hminus : P.minus T t x c = z x*b)
    (hw : P.plus T t x c + P.minus T t x c = 1+z x*w)
    (hg : g = 2*P.plus T t x c*b*r*r/((1+z x*w)*(1+z x*w)))
    (hpade : log (1+z x*w) ≤ z x*w*(6+z x*w)/(6+4*(z x*w)))
    (hD : D = g/m*(1+g*z x)) (hy : y = discount η D)
    (he : P.cost x / P.ρ x + (w*(6+w*z x)/(m*(6+4*(w*z x))) - y - y*y/2) ≤ H) :
    P.Check T t η H x c r := by
  have hz : 0 < z x := sub_pos.mpr hx
  have ha : 0 < P.plus T t x c := exp_pos _
  have h0 : 0 ≤ P.minus T t x c := (mul_nonneg hz.le hb).trans_eq hminus.symm
  have hF : 0 < 1+z x*w := (add_pos_of_pos_of_nonneg ha h0).trans_eq hw
  have hg0 : 0 ≤ g := by
    rw [hg,show 2*P.plus T t x c*b*r*r = 2*P.plus T t x c*b*r^2 by ring]
    positivity
  have hd0 : 0 ≤ D := by rw [hD]; positivity
  have hχ : chi (P.plus T t x c) (P.minus T t x c) r = 2*z x*g := by
    rw [chi,hw,hminus,hg]
    ring
  refine Rule.check_of_log (P := P) (T := T) (t := t) (x := x)
    ((mul_pos hz hm).trans_eq hρ.symm) h0 hr hη hd0 ?_ ?_
  · rw [hχ,hρ,hD]
    apply le_of_eq
    field_simp
  · rw [hρ,hw]
    rw [hρ,hy] at he
    linarith only [he, excess_log hz hm hF hpade]

end Spencer.Harmonic
