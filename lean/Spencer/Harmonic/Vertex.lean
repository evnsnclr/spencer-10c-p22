import Spencer.Harmonic.Excluded

/-!
# Harmonic rounding for arbitrary thresholds

One row inequality per threshold is allowed. Both signs and fixed affine
shifts can be included in the row index. The argument works on the closed
cube and includes the empty row or column set.
-/
noncomputable section
open Real Finset Set
namespace Spencer.Harmonic.Rule
open Global.Round (sign)

variable {n : ℕ} {ι : Type*} [Fintype ι]
variable (P : Rule) (h : Scalar P)
include h

private theorem nonnegative_vertex
    (A : ι → Fin n → ℝ) (ha : ∀ i j, |A i j| ≤ 1)
    (x : Fin n → ℝ) (hx : ∀ j, x j ∈ Icc (0:ℝ) 1)
    (hb : (∑ j, P.ρ (x j)) ≤ 1) (Δ : ι → ℝ)
    (hu : ∀ i, P.t₀ ≤ P.α * (Δ i - ∑ j, A i j * x j))
    (hs : (∑ i, exp (-P.Q (P.α * (Δ i - ∑ j, A i j * x j)))) < P.s) :
    ∃ e : Fin n → ℝ, (∀ j, e j = 1 ∨ e j = -1) ∧ ∀ i, (∑ j, A i j * e j) ≤ Δ i := by
  classical
  by_contra fail
  have hv (ε : Fin n → Bool) : ∃ i, Δ i < ∑ j, A i j * sign (ε j) := by
    by_contra! he
    exact fail ⟨fun j => sign (ε j), fun j => by dsimp only [sign]; split <;> simp, he⟩
  have hd : P.t₀ ≤ P.α * ∑ j, z (x j) := by
    obtain ⟨i, hi⟩ := hv (fun _ => true)
    simp only [sign, if_true, mul_one] at hi
    refine (hu i).trans (mul_le_mul_of_nonneg_left
      ((sub_le_sub_right hi.le (∑ j, A i j * x j)).trans ?_) h.α_pos.le)
    rw [← sum_sub_distrib]
    refine sum_le_sum fun j _ => ?_
    have hc : A i j ≤ 1 := (le_abs_self _).trans (ha i j)
    unfold z
    linarith only [mul_le_mul_of_nonneg_right hc (sub_nonneg.mpr (hx j).2)]
  have he (ε : Fin n → Bool) : P.mass x ε ≤ ∑ i, P.bad x (A i) (Δ i) ε := by
    obtain ⟨i,hi⟩ := hv ε
    refine le_trans ?_ (single_le_sum (f := fun j => P.bad x (A j) (Δ j) ε)
      (fun j _ => P.bad_nonneg h x _ hx _ ε) (mem_univ i))
    simp [bad,hi]
  have hle := (P.total_weight h x hx hb hd).trans (sum_le_sum (s := univ) (fun ε _ => he ε))
  rw [sum_comm] at hle
  have bound := hle.trans (sum_le_sum fun i _ =>
    P.excluded_weight h x (A i) hx (ha i) hb (Δ i) (hu i))
  rw [← sum_mul] at bound
  have hlt := mul_lt_mul_of_pos_right hs (div_pos (exp_pos (P.lower x)) h.s_pos)
  rw [mul_div_cancel₀ _ h.s_pos.ne'] at hlt
  exact (not_lt.mpr bound) hlt

/-- Harmonic rounding at a common margin scale, with arbitrary thresholds on
the rows of a real matrix. -/
theorem vertex
    (A : ι → Fin n → ℝ) (ha : ∀ i j, |A i j| ≤ 1)
    (x : Fin n → ℝ) (hx : ∀ j, |x j| ≤ 1)
    (hb : (∑ j, P.ρ |x j|) ≤ 1) (Δ : ι → ℝ)
    (hu : ∀ i, P.t₀ ≤ P.α * (Δ i - ∑ j, A i j * x j))
    (hs : (∑ i, exp (-P.Q (P.α * (Δ i - ∑ j, A i j * x j)))) < P.s) :
    ∃ e : Fin n → ℝ, (∀ j, e j = 1 ∨ e j = -1) ∧ ∀ i, (∑ j, A i j * e j) ≤ Δ i := by
  let s := fun j => if 0 ≤ x j then (1:ℝ) else -1
  let B := fun i j => A i j * s j
  let y := fun j => |x j|
  have hy (j) : y j ∈ Icc (0:ℝ) 1 := ⟨abs_nonneg _, hx j⟩
  have hB (i j) : |B i j| ≤ 1 := by
    simp [B, abs_mul, show |s j| = 1 by unfold s; split <;> norm_num, ha i j]
  have he (i) : (∑ j, B i j * y j) = ∑ j, A i j * x j := by
    refine sum_congr rfl fun j _ => ?_
    by_cases hj : 0 ≤ x j
    · simp [B,y,s,hj,abs_of_nonneg hj]
    · simp [B,y,s,hj,abs_of_neg (not_le.mp hj)]
  obtain ⟨e,hε,hg⟩ := P.nonnegative_vertex h B hB y hy hb Δ
    (by simpa only [he] using hu) (by simpa only [he] using hs)
  refine ⟨fun j => s j * e j, ?_, ?_⟩
  · intro j
    rcases hε j with h|h <;> simp only [s,h] <;> split <;> norm_num
  · intro i
    simpa only [B, mul_assoc] using hg i

end Spencer.Harmonic.Rule
