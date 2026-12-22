import Spencer.Harmonic.Data
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The absolute value of the first Fourier coefficient of a product

The excess above a row threshold is a sum of signed coordinates, up to a
constant phase. Bounding the real part by the norm preserves a saving on
each coordinate whose two signs have comparable weights.
-/
noncomputable section
open Set Finset Real
namespace Spencer.Harmonic

open Global.Round (sign)

private def phase (u : ℝ) := Complex.exp ((π*u/2 : ℝ)*Complex.I)

private lemma phase_re (u : ℝ) : (phase u).re = cos (π*u/2) := by
  rw [phase, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    Complex.I_re, mul_zero, zero_mul, sub_zero, add_zero]

private lemma phase_im (u : ℝ) : (phase u).im = sin (π*u/2) := by
  rw [phase, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  simp only [Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
    Complex.I_im, mul_one, zero_mul, add_zero, zero_add]

private lemma phase_add (u v : ℝ) : phase (u+v) = phase u * phase v := by
  unfold phase
  rw [mul_add, add_div, Complex.ofReal_add, add_mul, Complex.exp_add]

private lemma sine_bound {c : ℝ} (hc : |c| ≤ 1) : |c| ≤ |sin (π*c/2)| := by
  have h : |π*c/2| = π*|c|/2 := by rw [abs_div, abs_mul, abs_two, abs_of_pos pi_pos]
  have h' : |π*c/2| ≤ π/2 := by rw [h]; gcongr; exact mul_le_of_le_one_right pi_pos.le hc
  refine le_trans ?_ (Real.mul_abs_le_abs_sin h')
  rw [h]
  apply le_of_eq
  field_simp

private lemma atom {c r a b : ℝ} (hc : |c| ≤ 1) (hr : r ∈ Icc (0:ℝ) |c|)
    (ha : 0 ≤ a) (hb : 0 ≤ b) :
    ‖(a:ℂ)*phase c + (b:ℂ)*phase (-c)‖ ≤ G r a b := by
  have hs : r^2 ≤ sin (π*c/2)^2 := by
    rw [← sq_abs (sin _)]
    exact pow_le_pow_left₀ hr.1 (hr.2.trans (sine_bound hc)) 2
  apply Real.le_sqrt_of_sq_le
  rw [Complex.sq_norm, Complex.normSq_apply]
  simp only [Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
    Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, add_zero, phase_re, phase_im,
    mul_neg, neg_div, cos_neg, sin_neg]
  calc
    _ = (a+b)^2 - 4*a*b*sin (π*c/2)^2 := by
      linear_combination (a+b)^2 * Real.sin_sq_add_cos_sq (π*c/2)
    _ ≤ _ := sub_le_sub_left (mul_le_mul_of_nonneg_left hs (by positivity)) _

variable {ι : Type*} [Fintype ι]

private lemma phase_sum (u : ι → ℝ) :
    phase (∑ i, u i) = ∏ i, phase (u i) := by
  unfold phase
  simp only [div_eq_mul_inv]
  rw [Finset.mul_sum, Finset.sum_mul, Complex.ofReal_sum, Finset.sum_mul, Complex.exp_sum]

/-- Sum of the harmonic correction against a product of nonnegative weights. -/
theorem fourier [DecidableEq ι] (g : ι → Bool → ℝ) (c r : ι → ℝ) (Δ : ℝ)
    (hg : ∀ i b, 0 ≤ g i b) (hc : ∀ i, |c i| ≤ 1)
    (hr : ∀ i, r i ∈ Icc (0:ℝ) |c i|) :
    (∑ ε : ι → Bool, (∏ i, g i (ε i)) * cos (π*((∑ i, c i * sign (ε i))-Δ)/2))
      ≤ ∏ i, G (r i) (g i true) (g i false) := by
  classical
  let z : ι → Bool → ℂ := fun i b => (g i b:ℂ) * phase (c i * sign b)
  have hn (i) : ‖∑ b, z i b‖ ≤ G (r i) (g i true) (g i false) := by
    simpa only [z, Fintype.sum_bool, sign, if_true, Bool.false_eq_true, if_false,
      mul_one, mul_neg] using atom (hc i) (hr i) (hg i true) (hg i false)
  let Y := (∏ i, ∑ b, z i b) * phase (-Δ)
  have hy : Y.re = ∑ ε : ι → Bool,
      (∏ i, g i (ε i)) * cos (π*((∑ i, c i * sign (ε i))-Δ)/2) := by
    unfold Y
    rw [Fintype.prod_sum (κ := fun _ : ι => Bool) z, Finset.sum_mul, Complex.re_sum]
    refine sum_congr rfl fun ε _ => ?_
    unfold z
    rw [prod_mul_distrib, ← Complex.ofReal_prod, ← phase_sum, mul_assoc,
      ← phase_add, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul,
      sub_zero, phase_re, sub_eq_add_neg]
  rw [← hy]
  refine (Complex.re_le_norm _).trans ?_
  unfold Y
  rw [norm_mul, norm_prod, phase, Complex.norm_exp_ofReal_mul_I, mul_one]
  exact prod_le_prod (fun i _ => norm_nonneg _) (fun i _ => hn i)

end Spencer.Harmonic
