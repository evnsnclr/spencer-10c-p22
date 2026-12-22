import Spencer.Harmonic.Data
import Mathlib.Analysis.Convex.SpecificFunctions.Basic

/-!
# Convexity and monotonicity of the harmonic mixture

The function G is the norm of a linear combination of two complex numbers
of unit modulus. The triangle inequality handles convexity. Monotonicity
uses the reverse triangle inequality and a two-point convexity argument.
It remains valid at G = 0.
-/
noncomputable section
open Real Set
namespace Spencer.Harmonic

private def unit (r : ℝ) : ℂ := ⟨1-2*r^2, 2*r*√(1-r^2)⟩

variable {r a b c d u v : ℝ}

private lemma unit_norm (hr : r ∈ Icc (0:ℝ) 1) : ‖unit r‖ = 1 := by
  have he := Real.sq_sqrt (show 0 ≤ 1-r^2 by nlinarith [hr.1,hr.2])
  have h : ‖unit r‖^2 = 1 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    dsimp [unit]
    linear_combination 4*r^2 * he
  nlinarith only [h,norm_nonneg (unit r)]

private lemma G_norm (hr : r ∈ Icc (0:ℝ) 1) (a b : ℝ) :
    G r a b = ‖(a:ℂ)+(b:ℂ)*unit r‖ := by
  have he := Real.sq_sqrt (show 0 ≤ 1-r^2 by nlinarith [hr.1,hr.2])
  unfold G
  symm
  rw [← Real.sqrt_sq (norm_nonneg _), Complex.sq_norm, Complex.normSq_apply]
  congr 1
  simp only [Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
    Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, add_zero, zero_add, unit]
  linear_combination 4*r^2*b^2 * he

lemma G_add_le (hr : r ∈ Icc (0:ℝ) 1) (a b c d : ℝ) :
    G r (a+c) (b+d) ≤ G r a b + G r c d := by
  rw [G_norm hr,G_norm hr,G_norm hr,Complex.ofReal_add,Complex.ofReal_add,add_mul,
    add_add_add_comm]
  exact norm_add_le _ _

lemma G_mul (hr : r ∈ Icc (0:ℝ) 1) (hu : 0 ≤ u) (a b : ℝ) :
    G r (u*a) (u*b) = u*G r a b := by
  rw [G_norm hr, G_norm hr, Complex.ofReal_mul, Complex.ofReal_mul,
    mul_assoc, ← mul_add, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hu]

lemma G_le (hr : r ∈ Icc (0:ℝ) 1) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    G r a b ≤ a+b := by
  rw [G_norm hr]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, unit_norm hr, Complex.norm_real, Complex.norm_real,
    Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg ha, abs_of_nonneg hb, mul_one]

lemma G_change (hr : r ∈ Icc (0:ℝ) 1) (hac : a ≤ c) (hbd : b ≤ d) :
    G r a b ≤ G r c d + (c+d-(a+b)) := by
  have he := G_add_le hr c d (a-c) (b-d)
  rw [add_sub_cancel,add_sub_cancel] at he
  refine he.trans <| add_le_add le_rfl ?_
  rw [G_norm hr]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, unit_norm hr, Complex.norm_real, Complex.norm_real,
    Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonpos (sub_nonpos.mpr hac),
    abs_of_nonpos (sub_nonpos.mpr hbd), mul_one]
  exact le_of_eq (by ring)

private lemma convex_power {p : ℝ} (hp : 1 ≤ p) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v = 1) :
    (u*a+v*b)^p ≤ u*a^p+v*b^p :=
  (convexOn_rpow hp).2 ha hb hu hv hs

/-- If mass moves from the smaller to the larger component, the sum of
their powers cannot decrease. -/
private lemma spread {p F F' G G' : ℝ} (hp : 1 ≤ p)
    (hG' : 0 ≤ G') (hG : G' ≤ G) (hGF : G ≤ F)
    (hF : F ≤ F') (hshift : G ≤ G' + (F'-F)) :
    F^p + G^p ≤ F'^p + G'^p := by
  rcases (hG.trans (hGF.trans hF)).eq_or_lt with he | he
  · have h1 := le_antisymm hF (he.ge.trans (hG.trans hGF))
    have h2 := le_antisymm hG ((hGF.trans hF).trans he.ge)
    rw [h1,h2]
  let u := (F-G')/(F'-G')
  let v := (F'-F)/(F'-G')
  have hu : 0 ≤ u := div_nonneg (sub_nonneg.mpr (hG.trans hGF)) (sub_pos.mpr he).le
  have hv : 0 ≤ v := div_nonneg (sub_nonneg.mpr hF) (sub_pos.mpr he).le
  have hne := (sub_pos.mpr he).ne'
  have hs : u+v = 1 := by unfold u v; field_simp; ring
  have h1 : u*F'+v*G' = F := by unfold u v; field_simp; ring
  have h2 : v*F'+u*G' = G'+(F'-F) := by unfold u v; field_simp; ring
  have ha := convex_power hp (hG'.trans he.le) hG' hu hv hs
  have hb := convex_power hp (hG'.trans he.le) hG' hv hu (by linarith only [hs])
  rw [h1] at ha
  rw [h2] at hb
  have hc := (rpow_le_rpow (hG'.trans hG) hshift (zero_le_one.trans hp)).trans hb
  linarith only [ha,hc,congrArg (fun z => z*F'^p) hs,congrArg (fun z => z*G'^p) hs]

lemma G_nonneg (r a b : ℝ) : 0 ≤ G r a b := sqrt_nonneg _

variable {η ρ : ℝ}

/-- The two-atom moment is monotone in both nonnegative weights, including
the case of a zero Fourier norm. -/
theorem mix_mono (hρ : ρ ∈ Ioc (0:ℝ) 1) (hη : η ∈ Icc (0:ℝ) (1/2))
    (hr : r ∈ Icc (0:ℝ) 1) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hac : a ≤ c) (hbd : b ≤ d) :
    mix η ρ r a b ≤ mix η ρ r c d := by
  have hp : 1 ≤ 1/ρ := (one_le_div hρ.1).mpr hρ.2
  have h0 : 0 ≤ 1/ρ := zero_le_one.trans hp
  have hf := Real.rpow_le_rpow (add_nonneg ha hb) (add_le_add hac hbd) h0
  unfold mix
  rcases le_total (G r a b) (G r c d) with h | h
  · exact add_le_add (mul_le_mul_of_nonneg_left hf (by linarith only [hη.2]))
      (mul_le_mul_of_nonneg_left (rpow_le_rpow (G_nonneg _ _ _) h h0) hη.1)
  · have hs := spread hp (G_nonneg _ _ _) h (G_le hr ha hb)
      (add_le_add hac hbd) (G_change hr hac hbd)
    linarith only [mul_le_mul_of_nonneg_left hs hη.1,
      mul_le_mul_of_nonneg_left hf (show 0 ≤ 1-2*η by linarith only [hη.2])]

lemma mix_convex (hρ : ρ ∈ Ioc (0:ℝ) 1) (hη : η ∈ Icc (0:ℝ) (1/2))
    (hr : r ∈ Icc (0:ℝ) 1) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v = 1) :
    mix η ρ r (u*a+v*c) (u*b+v*d) ≤ u*mix η ρ r a b + v*mix η ρ r c d := by
  have hp : 1 ≤ 1/ρ := (one_le_div hρ.1).mpr hρ.2
  have h1 := convex_power hp (add_nonneg ha hb) (add_nonneg hc hd) hu hv hs
  have hg : G r (u*a+v*c) (u*b+v*d) ≤ u*G r a b + v*G r c d := by
    rw [← G_mul hr hu, ← G_mul hr hv]
    exact G_add_le hr _ _ _ _
  have h2 := (rpow_le_rpow (G_nonneg _ _ _) hg (zero_le_one.trans hp)).trans
    (convex_power hp (G_nonneg _ _ _) (G_nonneg _ _ _) hu hv hs)
  unfold mix
  rw [show u*a+v*c+(u*b+v*d)=u*(a+b)+v*(c+d) by ring]
  linarith only [mul_le_mul_of_nonneg_left h1 (show 0 ≤ 1-η by linarith only [hη.2]),
    mul_le_mul_of_nonneg_left h2 hη.1]

lemma mix_scale (hr : r ∈ Icc (0:ℝ) 1) (hu : 0 ≤ u)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (η ρ : ℝ) :
    mix η ρ r (u*a) (u*b) = u^(1/ρ) * mix η ρ r a b := by
  rw [mix, mix, G_mul hr hu, ← mul_add, Real.mul_rpow hu (add_nonneg ha hb),
    Real.mul_rpow hu (G_nonneg _ _ _)]
  ring

end Spencer.Harmonic
