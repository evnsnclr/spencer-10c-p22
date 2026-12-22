import Spencer.Harmonic.PanelData
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Verification of the sharper cosine majorant

The first interval is handled by the quadratic bound on 1−cos. Subsequent
intervals use an upper bound at their right endpoint and a lower bound at
their left endpoint. The final test also controls the entire half-line.
-/
noncomputable section
open Real Finset Set Filter Topology
namespace Spencer.Harmonic

private lemma sine_terms {y : ℝ} (hy : y ∈ Icc (0:ℝ) 1.57) :
    Antitone (fun n : ℕ => y^(2*n+1) / (Nat.factorial (2*n+1):ℝ)) := by
  apply antitone_nat_of_succ_le
  intro n
  have hy0 := hy.1
  have hlarge : y^2 ≤ (2*(n:ℝ)+1+1+1)*(2*(n:ℝ)+1+1) := by
    nlinarith [hy.2, Nat.cast_nonneg (α := ℝ) n]
  rw [show 2*(n+1)+1 = 2*n+1+1+1 by omega, Nat.factorial_succ (2*n+1+1),
    Nat.factorial_succ (2*n+1), pow_succ, pow_succ]
  push_cast
  have hfac : (0:ℝ) < Nat.factorial (2*n+1) := by exact_mod_cast Nat.factorial_pos _
  field_simp
  linarith only [mul_le_mul_of_nonneg_left hlarge (pow_nonneg hy0 (2*n+1))]

lemma sin_le_sin13 {y : ℝ} (hy : y ∈ Icc (0:ℝ) 1.57) : sin y ≤ sin13 y := by
  have hs := (Real.hasSum_sin y).tendsto_sum_nat
  simp only [mul_div_assoc] at hs
  have hu := (sine_terms hy).tendsto_le_alternating_series hs 3
  refine hu.trans (le_of_eq ?_)
  norm_num [sum_range_succ, Nat.factorial, sin13]
  ring

private lemma cosine_identity (w : ℝ) :
    1 - cos (π*w/2) = 2 * sin (π*w/4)^2 := by
  rw [show π*w/2 = 2*(π*w/4) by ring, Real.cos_two_mul_eq_one_sub]
  ring

private lemma cos_cap {i : ℕ} {w : ℝ} (hw : 0 ≤ w)
    (h : w ≤ ((i:ℝ)+1)/128 ∨ i = 256) :
    1 - cos (π*w/2) ≤ cosCap i := by
  unfold cosCap
  dsimp only
  split
  · rename_i hy
    have hw' : w ≤ ((i:ℝ)+1)/128 := h.resolve_right (by intro he; rw [he] at hy; norm_num at hy)
    let y := (11:ℝ)*((i:ℝ)+1)/(14*128)
    have hh : π*w/4 ≤ y := by
      unfold y
      have hp : π ≤ 22/7 := by linarith only [pi_lt_d4]
      linarith only [mul_le_mul_of_nonneg_right hp hw, hw']
    have hy' : y ≤ π/2 := by linarith only [show y ≤ 1.57 from hy, pi_gt_d2]
    have ha : 0 ≤ π*w/4 := by positivity
    have hle := Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith only [ha,pi_pos]) hy' hh
    have hs := sin_le_sin13 (y := y) ⟨ha.trans hh, hy⟩
    rw [cosine_identity]
    exact mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (Real.sin_nonneg_of_nonneg_of_le_pi ha (by linarith only [hh,hy',pi_pos]))
        (hle.trans hs) 2) zero_le_two
  · linarith only [Real.neg_one_le_cos (π*w/2)]

private lemma cos_small {K L η w : ℝ} (hK : 1/3 ≤ K) (hL : 0 ≤ L)
    (hη : η ∈ Icc (0:ℝ) (1/2)) (hw : 0 < w) (h : w ≤ 1/128) :
    exp (-K*w-L*w^2) ≤ 1-η+η*cos (π*w/2) := by
  have hs : sin (π*w/4)^2 ≤ w^2 :=
    (Real.sin_sq_le_sq (x := π*w/4)).trans (pow_le_pow_left₀ (by positivity)
      (by linarith only [mul_lt_mul_of_pos_right pi_lt_four hw]) 2)
  have h1 : η*(1-cos (π*w/2)) ≤ w^2 := by
    rw [cosine_identity]
    linarith only [mul_le_mul_of_nonneg_right hη.2 (sq_nonneg (sin (π*w/4))),hs]
  have h2 : w^2 ≤ w/(3+w) := by
    apply (le_div_iff₀ (by positivity : 0 < 3+w)).mpr
    have h3 : w*(3+w) ≤ 1 := by nlinarith
    linarith only [mul_le_mul_of_nonneg_left h3 hw.le]
  have h3 : 3/(3+w) ≤ 1-η+η*cos (π*w/2) := by
    have hsum : 3/(3+w) + w/(3+w) = 1 := by rw [← add_div, div_self (by positivity)]
    linarith only [h1,h2,hsum]
  refine le_trans ?_ h3
  rw [show -K*w-L*w^2 = -(K*w+L*w^2) by ring, exp_neg, inv_eq_one_div]
  apply (div_le_div_iff₀ (exp_pos _) (by positivity)).mpr
  linarith only [Real.add_one_le_exp (K*w+L*w^2),
    mul_le_mul_of_nonneg_right hK hw.le, mul_nonneg hL (sq_nonneg w)]

private lemma index_of {w : ℝ} (hw : 1/128 ≤ w) :
    ∃ i : ℕ, 1 ≤ i ∧ i ≤ 256 ∧ (i:ℝ)/128 ≤ w ∧ (w ≤ ((i:ℝ)+1)/128 ∨ i = 256) := by
  rcases le_total 2 w with h | h
  · exact ⟨256, by decide, le_rfl, by norm_num; exact h, .inr rfl⟩
  let i := ⌊128*w⌋₊
  have ha : (i:ℝ) ≤ 128*w := Nat.floor_le (by linarith)
  have hb : 128*w < (i:ℝ)+1 := Nat.lt_floor_add_one _
  have hc : (1:ℝ) ≤ i := by
    by_contra! hlt
    have hi : i < 1 := by exact_mod_cast hlt
    rw [show i = 0 by omega, Nat.cast_zero] at hb
    linarith only [hw,hb]
  have hd : (i:ℝ) ≤ 256 := by linarith only [ha,h]
  exact ⟨i, by exact_mod_cast hc, by exact_mod_cast hd, by linarith only [ha],
    .inl (by linarith only [hb])⟩

/-- The finite table of 256 sine-polynomial tests gives the full majorant. -/
theorem Sharp.cosine {K L η : ℝ} (h : Sharp K L η) (hK : 1/3 ≤ K)
    (hL : 0 ≤ L) (hη : η ∈ Icc (0:ℝ) (1/2)) : CosineBound K L η := by
  intro w hw
  rcases le_total w (1/128) with hl | hl
  · exact cos_small hK hL hη hw hl
  obtain ⟨i,hi,hj,ha,hb⟩ := index_of hl
  have hs := mul_le_mul_of_nonneg_left (cos_cap hw.le hb) hη.1
  have he : exp (-K*w-L*w^2) ≤ exp (-(K*((i:ℝ)/128)+L*((i:ℝ)/128)^2)) := by
    apply Real.exp_le_exp.mpr
    linarith only [mul_le_mul_of_nonneg_left ha (show 0 ≤ K by linarith only [hK]),
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) ha 2) hL]
  have ht := h i hi hj
  dsimp only at ht
  linarith only [hs,he,ht]

end Spencer.Harmonic
