import Spencer.Harmonic.Data
import Spencer.Global.Total

/-!
# Entropy lower bound and the slack in the total resource

We use the product trial measure of Gu's rounding argument and the first
two moments already proved in `Spencer.Global.Total`. Tangent lines to the
perspective of the square expose the extra mass available if the closest
vertex fails to satisfy a row.
-/
noncomputable section
open Set Finset Real
namespace Spencer.Harmonic.Rule
open Global.Round (dist sign)
open Global.Round.Total (law avg avg_sum avg_sq law_sum step exp_average)

variable {n : ℕ} (P : Rule)

def prob (x : ℝ) (b : Bool) := if b then P.q x else P.p x
def gain (x : ℝ) (b : Bool) := if b then -log (P.q x) else -log (P.ell x / P.V x)
def gainMean (x : ℝ) := P.q x * P.gain x true + P.p x * P.gain x false

def trial (x : Fin n → ℝ) (i : Fin n) := P.prob (x i)
def score (x : Fin n → ℝ) (ε : Fin n → Bool) :=
  -P.f (dist x ε) + ∑ i, P.gain (x i) (ε i)

lemma trial_sum (x : Fin n → ℝ) (i : Fin n) : (∑ b, P.trial x i b) = 1 := by
  simp [trial, prob, q]

lemma avg_dist (x : Fin n → ℝ) (hx : ∀ i, x i ∈ Icc (0:ℝ) 1) (i : Fin n) :
    avg (P.trial x) (step x) i = P.mean (x i) := by
  have h1 : 0 ≤ 1 - x i := by linarith [(hx i).2]
  have h2 : -1 - x i ≤ 0 := by linarith [(hx i).1]
  simp only [avg, Fintype.sum_bool, trial, prob, step, sign, if_true, Bool.false_eq_true,
    if_false, abs_of_nonneg h1, abs_of_nonpos h2]
  unfold q p mean z
  ring

lemma var_dist (x : Fin n → ℝ) (hx : ∀ i, x i ∈ Icc (0:ℝ) 1) (i : Fin n) :
    avg (P.trial x) (fun j b ↦ (step x j b)^2) i - (P.mean (x i))^2 = P.variance (x i) := by
  have h1 : 0 ≤ 1 - x i := by linarith [(hx i).2]
  have h2 : -1 - x i ≤ 0 := by linarith [(hx i).1]
  simp only [avg, Fintype.sum_bool, trial, prob, step, sign, if_true, Bool.false_eq_true,
    if_false, abs_of_nonneg h1, abs_of_nonpos h2]
  unfold variance q p mean z
  ring

lemma avg_gain (x : Fin n → ℝ) (i : Fin n) :
    avg (P.trial x) (fun j ↦ P.gain (x j)) i = P.gainMean (x i) := by
  rw [avg, Fintype.sum_bool]
  rfl

lemma avg_score (x : Fin n → ℝ) (hx : ∀ i, x i ∈ Icc (0:ℝ) 1) :
    (∑ ε, law (P.trial x) ε * P.score x ε) =
      0 - P.lam * ((∑ i, P.mean (x i))^2 + ∑ i, P.variance (x i)) +
      (-P.nu) * (∑ i, P.mean (x i)) + ∑ i, P.gainMean (x i) := by
  have h1 := avg_sum (P.trial_sum x) (step x)
  have h2 := avg_sq (P.trial_sum x) (step x)
  have hg := avg_sum (P.trial_sum x) (fun j ↦ P.gain (x j))
  simp_rw [P.avg_dist x hx] at h1 h2
  simp_rw [P.var_dist x hx] at h2
  simp_rw [P.avg_gain] at hg
  calc
    _ = ∑ ε, ((0:ℝ) * law (P.trial x) ε - P.lam * (law (P.trial x) ε * (dist x ε)^2) +
        (-P.nu) * (law (P.trial x) ε * dist x ε) +
        law (P.trial x) ε * ∑ j, P.gain (x j) (ε j)) := by
      apply Finset.sum_congr rfl
      intro ε _
      unfold score f
      ring
    _ = _ := by
      rw [sum_add_distrib, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum,
        ← mul_sum, law_sum (P.trial_sum x), mul_one, hg]
      change (∑ ε, law (P.trial x) ε * dist x ε) = _ at h1
      change (∑ ε, law (P.trial x) ε * (dist x ε)^2) = _ at h2
      rw [h1,h2]

variable (h : Scalar P)
include h

lemma lam_pos : 0 < P.lam :=
  mul_pos h.A_pos (pow_pos h.α_pos 2)

lemma ρ_nonneg {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) : 0 ≤ P.ρ x := by
  rcases hx.2.eq_or_lt with e | e
  · rw [e, h.ρ_one]
  · exact (h.ρ_pos x ⟨hx.1,e⟩).le

lemma wt_nonneg {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) (b : Bool) : 0 ≤ P.wt x b := by
  cases b
  · exact mul_nonneg (sub_nonneg.mpr hx.2) (h.V_pos x hx).le
  · exact zero_le_one

lemma prob_nonneg {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) (b : Bool) : 0 ≤ P.prob x b := by
  cases b
  · exact mul_nonneg (sub_nonneg.mpr hx.2) (h.ell_pos x hx).le
  · exact (h.q_pos x hx).le

lemma prob_gain {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) (b : Bool) :
    P.prob x b * exp (P.gain x b) = P.wt x b := by
  cases b
  · change z x * P.ell x * exp (-log (P.ell x / P.V x)) = z x * P.V x
    rw [exp_neg, exp_log (div_pos (h.ell_pos _ hx) (h.V_pos _ hx)), inv_div, mul_assoc,
      mul_div_cancel₀ _ (h.ell_pos _ hx).ne']
  · change P.q x * exp (-log (P.q x)) = 1
    rw [exp_neg, exp_log (h.q_pos _ hx), mul_inv_cancel₀ (h.q_pos _ hx).ne']

lemma trial_nonneg (x : Fin n → ℝ) (hx : ∀ i, x i ∈ Icc (0:ℝ) 1)
    (ε : Fin n → Bool) : 0 ≤ law (P.trial x) ε :=
  Finset.prod_nonneg (fun i _ ↦ P.prob_nonneg h (hx i) (ε i))

lemma pointwise (x : Fin n → ℝ) (hx : ∀ i, x i ∈ Icc (0:ℝ) 1)
    (ε : Fin n → Bool) :
    law (P.trial x) ε * exp (P.score x ε) = P.mass x ε := by
  unfold mass
  simp_rw [← P.prob_gain h (hx _) _]
  rw [score, exp_add, exp_sum, Finset.prod_mul_distrib]
  unfold law trial
  ring

lemma tangent {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) (S : ℝ) :
    2*S*P.mean x - S^2*P.ρ x ≤ (P.mean x)^2 / P.ρ x := by
  rcases hx.2.eq_or_lt with e | e
  · simp [e, h.ρ_one, mean, z]
  · apply (le_div_iff₀ (h.ρ_pos x ⟨hx.1,e⟩)).mpr
    nlinarith only [sq_nonneg (S*P.ρ x - P.mean x)]

lemma mean_ge_z {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) : z x ≤ P.mean x :=
  le_mul_of_one_le_right (sub_nonneg.mpr hx.2)
    (le_add_of_nonneg_right (mul_nonneg (mul_nonneg (by norm_num) hx.1) (h.ell_pos x hx).le))

omit h in
lemma cost_eq (x : ℝ) :
    P.cost x = -P.gainMean x + P.lam*((P.mean x)^2/P.ρ x + P.variance x) +
      P.nu * P.mean x := by
  simp only [cost, gainMean, gain, Bool.false_eq_true, if_false, if_true]
  ring

def lower (x : Fin n → ℝ) :=
  -(∑ i, P.cost (x i)) + P.A * P.t₀^2 * (1 - ∑ i, P.ρ (x i))

lemma avg_score_lower (x : Fin n → ℝ) (hx : ∀ i, x i ∈ Icc (0:ℝ) 1)
    (hb : (∑ i, P.ρ (x i)) ≤ 1) (hd : P.t₀ ≤ P.α * ∑ i, z (x i)) :
    P.lower x ≤ ∑ ε, law (P.trial x) ε * P.score x ε := by
  let S := ∑ i, P.mean (x i)
  have hS : P.t₀ ≤ P.α*S := hd.trans <| mul_le_mul_of_nonneg_left
    (sum_le_sum fun i _ => P.mean_ge_z h (hx i)) h.α_pos.le
  have hS2 : P.A*P.t₀^2 ≤ P.lam*S^2 := by
    unfold lam
    rw [mul_assoc, ← mul_pow]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h.t₀_pos.le hS 2) h.A_pos.le
  have ht := Finset.sum_le_sum (s := univ) (fun i _ => P.tangent h (hx i) S)
  rw [sum_sub_distrib, ← mul_sum, ← mul_sum] at ht
  rw [P.avg_score x hx, lower]
  simp only [P.cost_eq, sum_add_distrib, ← mul_sum, sum_neg_distrib]
  dsimp [S] at ht hS2
  linarith only [mul_le_mul_of_nonneg_right hS2 (sub_nonneg.mpr hb),
    mul_le_mul_of_nonneg_left ht (P.lam_pos h).le]

/-- Extra mass proportional to the unused fraction of the resource in the exponent. -/
theorem total_weight (x : Fin n → ℝ) (hx : ∀ i, x i ∈ Icc (0:ℝ) 1)
    (hb : (∑ i, P.ρ (x i)) ≤ 1) (hd : P.t₀ ≤ P.α * ∑ i, z (x i)) :
    exp (P.lower x) ≤ ∑ ε, P.mass x ε := by
  refine (exp_average (law (P.trial x)) (P.score x) _ (P.trial_nonneg h x hx)
    (law_sum (P.trial_sum x)) (P.avg_score_lower h x hx hb hd)).trans ?_
  exact le_of_eq <| sum_congr rfl fun ε _ => P.pointwise h x hx ε

end Spencer.Harmonic.Rule
