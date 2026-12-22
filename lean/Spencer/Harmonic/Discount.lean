import Spencer.Harmonic.Mixture
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# A rational lower bound on the harmonic saving

The proof takes a lower bound on D. It remains valid when the Fourier
factor vanishes, including the case χ = 1, and uses no logarithm of G.
-/
noncomputable section
open Real Set Finset
namespace Spencer.Harmonic

def discount (η D : ℝ) :=
  η * (1 - 1/(1 + D*(1 + D/2 + D*D/6)))

def chi (a b r : ℝ) := 4*a*b*r^2/(a+b)^2

private lemma log_quadratic {x : ℝ} (hx : x ∈ Ico (0:ℝ) 1) :
    log (1-x) ≤ -x-x^2/2 := by
  let f := fun y : ℝ => -y-y^2/2-log (1-y)
  let g := fun y : ℝ => y^2/(1-y)
  have hd (y) (hy : y ∈ Ico (0:ℝ) 1) : HasDerivAt f (g y) y := by
    have hi := hasDerivAt_id' y
    have hne := (sub_pos.mpr hy.2).ne'
    have hf := (hi.neg.sub ((hi.pow 2).div_const 2)).sub ((hi.const_sub 1).log hne)
    convert hf using 1
    all_goals first | rfl | (dsimp [g]; field_simp; ring)
  have h0 : MonotoneOn f (Ico (0:ℝ) 1) := by
    refine monotoneOn_of_hasDerivWithinAt_nonneg (f' := g) (convex_Ico 0 1)
      (fun y hy => (hd y hy).continuousAt.continuousWithinAt)
      (fun y hy => (hd y (interior_subset hy)).hasDerivWithinAt) ?_
    intro y hy
    exact div_nonneg (sq_nonneg _) (sub_nonneg.mpr
      (show y ∈ Ico (0:ℝ) 1 from interior_subset hy).2.le)
  have h := h0 ⟨le_rfl,zero_lt_one⟩ hx hx.1
  simpa [f, sub_nonneg] using h

lemma quadratic (x : ℝ) (hx : 0 ≤ x) :
    1-x ≤ exp (-x-x^2/2) := by
  rcases lt_or_ge x 1 with he | he
  · exact (Real.log_le_iff_le_exp (sub_pos.mpr he)).mp (log_quadratic ⟨hx,he⟩)
  · exact (sub_nonpos.mpr he).trans (exp_pos _).le

private lemma exp_recip (D : ℝ) (hD : 0 ≤ D) :
    exp (-D) ≤ 1/(1+D*(1+D/2+D*D/6)) := by
  have he := Real.sum_le_exp_of_nonneg hD 4
  norm_num [sum_range_succ,Nat.factorial] at he
  rw [exp_neg, ← one_div]
  exact one_div_le_one_div_of_le (by positivity) (by linarith only [he])

lemma discount_nonneg {D η : ℝ} (hD : 0 ≤ D) (hη : 0 ≤ η) :
    0 ≤ discount η D := by
  refine mul_nonneg hη (sub_nonneg.mpr ?_)
  exact (div_le_one (by positivity)).mpr (le_add_of_nonneg_right (by positivity))

lemma chi_mem {a b r : ℝ} (ha : 0 < a) (hb : 0 ≤ b) (hr : r ∈ Icc (0:ℝ) 1) :
    chi a b r ∈ Icc (0:ℝ) 1 := by
  unfold chi
  refine ⟨by positivity, (div_le_one (by positivity)).mpr ?_⟩
  have h1 : r^2 ≤ 1 := by nlinarith [hr.1,hr.2]
  linarith only [mul_le_mul_of_nonneg_left h1 (show 0 ≤ 4*a*b by positivity),
    sq_nonneg (a-b)]

private lemma G_sq {a b r : ℝ} (ha : 0 < a) (hb : 0 ≤ b)
    (hr : r ∈ Icc (0:ℝ) 1) :
    (G r a b)^2 = (a+b)^2*(1-chi a b r) := by
  have hne : (a+b)^2 ≠ 0 := by positivity
  have he : (a+b)^2*(1-chi a b r) = (a+b)^2-4*a*b*r^2 := by
    rw [mul_sub,mul_one,chi,mul_div_cancel₀ _ hne]
  unfold G
  rw [← he, sq_sqrt (mul_nonneg (sq_nonneg _) (sub_nonneg.mpr (chi_mem ha hb hr).2))]

private lemma pow_half {a : ℝ} (ha : 0 ≤ a) (ρ : ℝ) :
    (a^2)^(1/(2*ρ)) = a^(1/ρ) := by
  rw [← Real.rpow_natCast_mul ha]
  congr 1
  push_cast
  ring

private lemma G_power_le {a b r ρ D : ℝ} (ha : 0 < a) (hb : 0 ≤ b)
    (hr : r ∈ Icc (0:ℝ) 1) (hρ : 0 < ρ)
    (hd : D ≤ chi a b r/(2*ρ)*(1+chi a b r/2)) :
    (G r a b)^(1/ρ) ≤ (a+b)^(1/ρ)*exp (-D) := by
  have hχ := chi_mem ha hb hr
  rw [← pow_half (G_nonneg _ _ _) ρ, G_sq ha hb hr,
    Real.mul_rpow (sq_nonneg _) (sub_nonneg.mpr hχ.2),
    pow_half (add_nonneg ha.le hb) ρ]
  refine mul_le_mul_of_nonneg_left ?_ (rpow_nonneg (add_nonneg ha.le hb) _)
  refine (rpow_le_rpow (sub_nonneg.mpr hχ.2) (quadratic _ hχ.1)
    (by positivity : 0 ≤ 1/(2*ρ))).trans ?_
  rw [← Real.exp_mul, Real.exp_le_exp]
  simp only [div_eq_mul_inv] at hd ⊢
  linarith only [hd]

lemma mix_discount {ρ η a b r D : ℝ} (ha : 0 < a) (hb : 0 ≤ b)
    (hr : r ∈ Icc (0:ℝ) 1) (hρ : 0 < ρ) (hη : 0 ≤ η)
    (hD : 0 ≤ D) (hd : D ≤ chi a b r/(2*ρ)*(1+chi a b r/2)) :
    mix η ρ r a b ≤ exp (log (a+b)/ρ - discount η D - discount η D ^ 2 / 2) := by
  have hF := add_pos_of_pos_of_nonneg ha hb
  have h1 := (G_power_le ha hb hr hρ hd).trans
    (mul_le_mul_of_nonneg_left (exp_recip D hD) (rpow_nonneg hF.le _))
  calc
    _ ≤ (a+b)^(1/ρ)*(1-discount η D) := by
      unfold mix discount
      linarith only [mul_le_mul_of_nonneg_left h1 hη]
    _ ≤ (a+b)^(1/ρ)*exp (-discount η D - discount η D ^ 2 / 2) :=
      mul_le_mul_of_nonneg_left (quadratic _ (discount_nonneg hD hη)) (rpow_nonneg hF.le _)
    _ = _ := by
      rw [rpow_def_of_pos hF, ← exp_add]
      congr 1
      ring

theorem Rule.check_of_log {P : Rule} {T t x c r η D H : ℝ}
    (hρ : 0 < P.ρ x) (hb : 0 ≤ P.minus T t x c) (hr : r ∈ Icc (0:ℝ) 1)
    (hη : 0 ≤ η) (hD : 0 ≤ D)
    (hd : D ≤ chi (P.plus T t x c) (P.minus T t x c) r/(2*P.ρ x) *
      (1+chi (P.plus T t x c) (P.minus T t x c) r/2))
    (he : P.cost x / P.ρ x + log (P.plus T t x c + P.minus T t x c) / P.ρ x
      - discount η D - discount η D ^ 2 / 2 ≤ H) :
    P.Check T t η H x c r := by
  have ha : 0 < P.plus T t x c := exp_pos _
  exact (mix_discount ha hb hr hρ hη hD hd).trans
    (exp_le_exp.mpr (by linarith only [he]))

end Spencer.Harmonic
