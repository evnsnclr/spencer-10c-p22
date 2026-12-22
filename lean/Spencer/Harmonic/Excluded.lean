import Spencer.Harmonic.Allocation
import Spencer.Global.Excluded

/-!
# Exclusion with the full quadratic excess

The excess above a row threshold and all coordinate slacks are nonnegative
on a violating vertex. Squaring their sum keeps the excess square as well
as every diagonal coordinate term.
-/
noncomputable section
open Real Finset Set
namespace Spencer.Harmonic.Rule
open Global.Round (dist sign)
open Global.Round.Excluded (slack slack_nonneg slack_eq)

variable {n : ℕ} (P : Rule) (h : Scalar P)

def gainAt (T t x a : ℝ) (b : Bool) :=
  P.wt x b * exp (-T*|sign b-x|) * exp (-P.K T t*slack x a b-P.lam*(slack x a b)^2)

lemma plus_eq (T t x a : ℝ) (hx : x ∈ Icc (0:ℝ) 1) :
    P.gainAt T t x a true = P.plus T t x a := by
  simp only [gainAt, wt, slack, sign, plus, z, if_true, one_mul, mul_one,
    abs_of_nonneg (sub_nonneg.mpr hx.2), ← exp_add]
  congr 1
  ring

lemma minus_eq (T t x a : ℝ) (hx : x ∈ Icc (0:ℝ) 1) :
    P.gainAt T t x a false = P.minus T t x a := by
  simp only [gainAt, wt, slack, sign, minus, z, Bool.false_eq_true, if_false, mul_one, mul_neg,
    sub_neg_eq_add, abs_of_nonpos (show -1-x ≤ 0 by linarith [hx.1]), mul_assoc, ← exp_add]
  congr 2
  ring

include h

theorem mass_nonneg (x : Fin n → ℝ) (hx : ∀ j, x j ∈ Icc (0:ℝ) 1)
    (ε : Fin n → Bool) : 0 ≤ P.mass x ε :=
  mul_nonneg (Real.exp_pos _).le
    (Finset.prod_nonneg fun j _ ↦ P.wt_nonneg h (hx j) (ε j))

lemma gainAt_nonneg {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) (T t a : ℝ) (b : Bool) :
    0 ≤ P.gainAt T t x a b :=
  mul_nonneg (mul_nonneg (P.wt_nonneg h hx b) (Real.exp_pos _).le) (Real.exp_pos _).le

lemma decay_sum_le (T u d w : ℝ) (s : Fin n → ℝ) (hw : 0 ≤ w)
    (h0 : ∀ j, 0 ≤ s j) (hs : ∑ j, s j = d-u-w) :
    exp (-P.f d) ≤ exp (-P.f u + T*u) * exp (-T*d) *
      (∏ j, exp (-P.K T (P.α*u)*s j - P.lam*(s j)^2)) *
      exp (-P.K T (P.α*u)*w - P.lam*w^2) := by
  have hsq : (∑ j, s j ^ 2) + w^2 ≤ (d-u)^2 := by
    have h1 := sum_sq_le_sq_sum_of_nonneg (s := univ) (fun j _ ↦ h0 j)
    have h2 := mul_nonneg (sum_nonneg (s := univ) (fun j _ ↦ h0 j)) hw
    rw [hs] at h1 h2
    linarith only [h1,h2]
  have h3 := mul_le_mul_of_nonneg_left hsq (P.lam_pos h).le
  rw [← Real.exp_sum, ← Real.exp_add, ← Real.exp_add, ← Real.exp_add, Real.exp_le_exp,
    sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hs]
  unfold f K nu lam
  unfold lam at h3
  linarith only [h3]

lemma violating (x a : Fin n → ℝ) (hx : ∀ j, x j ∈ Icc (0:ℝ) 1)
    (ha : ∀ j, |a j| ≤ 1) (T Δ : ℝ) (ε : Fin n → Bool)
    (hv : Δ < ∑ j, a j * sign (ε j)) :
    let u := Δ - ∑ j, a j * x j
    let w := (∑ j, a j * sign (ε j)) - Δ
    P.mass x ε ≤ exp (-P.f u + T*u) * (∏ j, P.gainAt T (P.α*u) (x j) (a j) (ε j)) *
      exp (-P.K T (P.α*u)*w-P.lam*w^2) := by
  intro u w
  let s := fun j ↦ slack (x j) (a j) (ε j)
  have h0 : ∀ j, 0 ≤ s j := fun j ↦ slack_nonneg (x j) (ha j) (ε j)
  have hs : ∑ j, s j = dist x ε - u - w := by
    calc
      ∑ j, s j = ∑ j, (|sign (ε j)-x j| - a j*(sign (ε j)-x j)) :=
        sum_congr rfl fun j _ => slack_eq (hx j) (a j) (ε j)
      _ = _ := by
        simp only [u,w,Global.Round.dist,mul_sub,sum_sub_distrib]
        ring
  have hw : 0 ≤ ∏ j, P.wt (x j) (ε j) := prod_nonneg fun j _ ↦ P.wt_nonneg h (hx j) (ε j)
  refine (mul_le_mul_of_nonneg_right (P.decay_sum_le h T _ _ _ s
    (sub_nonneg.mpr hv.le) h0 hs) hw).trans ?_
  unfold gainAt Global.Round.dist
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, ← Real.exp_sum, ← Real.exp_sum, ← Finset.mul_sum]
  dsimp [s,w]
  exact le_of_eq (by ring)

def bad (x a : Fin n → ℝ) (Δ : ℝ) (ε : Fin n → Bool) :=
  if Δ < ∑ j, a j * sign (ε j) then P.mass x ε else 0

lemma bad_nonneg (x a : Fin n → ℝ) (hx : ∀ j, x j ∈ Icc (0:ℝ) 1)
    (Δ : ℝ) (ε : Fin n → Bool) : 0 ≤ P.bad x a Δ ε := by
  unfold bad
  split
  · exact P.mass_nonneg h x hx ε
  · exact le_rfl

lemma correction (x a : Fin n → ℝ) (hx : ∀ j, x j ∈ Icc (0:ℝ) 1)
    (ha : ∀ j, |a j| ≤ 1) (T Δ η : ℝ)
    (hη : η ∈ Icc (0:ℝ) (1/2))
    (hcos : CosineBound (P.K T (P.α*(Δ - ∑ j, a j * x j))) P.lam η)
    (ε : Fin n → Bool) :
    let u := Δ - ∑ j, a j * x j
    let w := (∑ j, a j * sign (ε j)) - Δ
    P.bad x a Δ ε ≤ exp (-P.f u + T*u) *
      ((∏ j, P.gainAt T (P.α*u) (x j) (a j) (ε j)) * (1-η+η*cos (π*w/2))) := by
  intro u w
  have hg := prod_nonneg (s := univ)
    (fun j _ ↦ P.gainAt_nonneg h (hx j) T (P.α*u) (a j) (ε j))
  unfold bad
  split
  · rename_i hv
    rw [← mul_assoc]
    exact (P.violating h x a hx ha T Δ ε hv).trans
      (mul_le_mul_of_nonneg_left (hcos w (sub_pos.mpr hv)) (mul_nonneg (exp_pos _).le hg))
  · refine mul_nonneg (exp_pos _).le (mul_nonneg hg ?_)
    linarith only [hη.2, mul_le_mul_of_nonneg_left (neg_one_le_cos (π*w/2)) hη.1]

lemma balance (T u : ℝ) (x : Fin n → ℝ) (hb : (∑ j, P.ρ (x j)) ≤ 1)
    (hH : -P.A*P.t₀^2 ≤ P.H T (P.α*u)) :
    -P.f u + T*u + ((∑ j, P.ρ (x j))*P.H T (P.α*u) - ∑ j, P.cost (x j))
      ≤ -P.Q (P.α*u) - log P.s + P.lower x := by
  have hk : T*(P.α*u)/P.α = T*u := by field_simp [h.α_pos.ne']
  have hh := mul_le_mul_of_nonneg_left hH (sub_nonneg.mpr hb)
  unfold H at hh
  unfold f H lower nu lam
  rw [hk] at hh ⊢
  linarith only [hh]

/-- A single row excludes at most its exponential price times a factor
common to the entire collection of rows. -/
theorem excluded_weight (x a : Fin n → ℝ) (hx : ∀ j, x j ∈ Icc (0:ℝ) 1)
    (ha : ∀ j, |a j| ≤ 1) (hb : (∑ j, P.ρ (x j)) ≤ 1)
    (Δ : ℝ) (hu : P.t₀ ≤ P.α*(Δ-∑ j, a j*x j)) :
    (∑ ε, P.bad x a Δ ε) ≤
      exp (-P.Q (P.α*(Δ-∑ j, a j*x j))) * (exp (P.lower x) / P.s) := by
  let u := Δ - ∑ j, a j * x j
  let t := P.α*u
  obtain ⟨T,η,hη,hH,hcos,hcheck⟩ := h.choose t hu
  let g := fun j b => P.gainAt T t (x j) (a j) b
  have he := P.harmonic_row h x a hx ha hb hη hcheck Δ g
    (fun j b => P.gainAt_nonneg h (hx j) _ _ _ _)
    (fun j => P.plus_eq _ _ _ _ (hx j)) (fun j => P.minus_eq _ _ _ _ (hx j))
  have hs := sum_le_sum (s := univ) (fun ε _ => P.correction h x a hx ha T Δ η hη hcos ε)
  rw [← Finset.mul_sum] at hs
  refine (hs.trans (mul_le_mul_of_nonneg_left he (exp_pos _).le)).trans ?_
  rw [← Real.exp_add, ← mul_div_assoc, ← Real.exp_add, ← Real.exp_log h.s_pos,
    ← Real.exp_sub, Real.exp_le_exp, add_sub_right_comm]
  exact P.balance h T u x hb hH

end Spencer.Harmonic.Rule
