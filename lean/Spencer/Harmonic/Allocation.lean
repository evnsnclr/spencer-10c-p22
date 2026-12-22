import Spencer.Harmonic.Total
import Spencer.Harmonic.Fourier
import Spencer.Harmonic.Holder

/-!
# From selected strips to the complete product bound

A coordinate on the boundary, x = 1, has one forced sign. Its unweighted
and harmonic factors are both one, as required for zero Hölder weight.
-/
noncomputable section
open Real Finset Set
namespace Spencer.Harmonic.Rule
open Global.Round (sign)

variable {n : ℕ} (P : Rule) (h : Scalar P)

lemma cost_one : P.cost 1 = 0 := by
  simp [cost, p, q, mean, variance, z]

lemma forced (T t c r : ℝ) :
    P.plus T t 1 c + P.minus T t 1 c = 1 ∧
    G r (P.plus T t 1 c) (P.minus T t 1 c) = 1 := by
  simp [plus, minus, z, G]

include h

lemma holder_row (x a : Fin n → ℝ) (hx : ∀ j, x j ∈ Icc (0:ℝ) 1)
    (ha : ∀ j, |a j| ≤ 1) (hb : (∑ j, P.ρ (x j)) ≤ 1) {T t η : ℝ}
    (hη : η ∈ Icc (0:ℝ) (1/2))
    (hcheck : ∀ x ∈ Ico (0:ℝ) 1, ∀ c : ℝ, |c| ≤ 1 →
      ∃ r ∈ Icc (0:ℝ) |c|, P.Check T t η (P.H T t) x c r) :
    ∃ r : Fin n → ℝ, (∀ j, r j ∈ Icc (0:ℝ) |a j|) ∧
      (1-η)*(∏ j, (P.plus T t (x j) (a j) + P.minus T t (x j) (a j))) +
      η*(∏ j, G (r j) (P.plus T t (x j) (a j)) (P.minus T t (x j) (a j))) ≤
      exp ((∑ j, P.ρ (x j))*P.H T t - ∑ j, P.cost (x j)) := by
  have h0 (j) : ∃ r ∈ Icc (0:ℝ) |a j|, 0 < P.ρ (x j) →
      P.Check T t η (P.H T t) (x j) (a j) r := by
    rcases (hx j).2.eq_or_lt with hj | hj
    · exact ⟨0,⟨le_rfl,abs_nonneg _⟩,fun hp => by rw [hj,h.ρ_one] at hp; exact (lt_irrefl _ hp).elim⟩
    obtain ⟨r,hr,hc⟩ := hcheck (x j) ⟨(hx j).1,hj⟩ _ (ha j)
    exact ⟨r,hr,fun _ => hc⟩
  choose r hr hc using h0
  refine ⟨r,hr,?_⟩
  rw [Finset.sum_mul, ← sum_sub_distrib]
  refine holder (fun j => P.ρ (x j)) _ _ _ ⟨hη.1,by linarith [hη.2]⟩
    (fun j => P.ρ_nonneg h (hx j)) hb ?_ (fun _ => sqrt_nonneg _) ?_ ?_
  · intro j
    exact add_nonneg (exp_pos _).le (mul_nonneg
      (mul_nonneg (sub_nonneg.mpr (hx j).2) (h.V_pos _ (hx j)).le) (exp_pos _).le)
  · intro j hj
    have he : x j = 1 :=
      (hx j).2.eq_or_lt.resolve_right (fun hlt => (h.ρ_pos _ ⟨(hx j).1,hlt⟩).ne' hj)
    rw [he, h.ρ_one, P.cost_one, zero_mul, sub_zero]
    exact ⟨(P.forced T t (a j) (r j)).1, (P.forced T t (a j) (r j)).2, rfl⟩
  · intro j hj
    rw [sub_div, mul_div_cancel_left₀ _ hj.ne']
    exact hc j hj

lemma harmonic_row (x a : Fin n → ℝ) (hx : ∀ j, x j ∈ Icc (0:ℝ) 1)
    (ha : ∀ j, |a j| ≤ 1) (hb : (∑ j, P.ρ (x j)) ≤ 1) {T t η : ℝ}
    (hη : η ∈ Icc (0:ℝ) (1/2))
    (hcheck : ∀ x ∈ Ico (0:ℝ) 1, ∀ c : ℝ, |c| ≤ 1 →
      ∃ r ∈ Icc (0:ℝ) |c|, P.Check T t η (P.H T t) x c r)
    (Δ : ℝ) (g : Fin n → Bool → ℝ) (hg : ∀ j b, 0 ≤ g j b)
    (hpos : ∀ j, g j true = P.plus T t (x j) (a j))
    (hneg : ∀ j, g j false = P.minus T t (x j) (a j)) :
    (∑ ε : Fin n → Bool, (∏ j, g j (ε j)) *
      (1-η+η*cos (π*((∑ j, a j * sign (ε j))-Δ)/2)))
    ≤ exp ((∑ j, P.ρ (x j))*P.H T t - ∑ j, P.cost (x j)) := by
  obtain ⟨r,hr,hprod⟩ := P.holder_row h x a hx ha hb hη hcheck
  simp_rw [← hpos, ← hneg] at hprod
  have hF := fourier g a r Δ hg ha hr
  refine le_trans ?_ hprod
  have h0 : (∑ ε : Fin n → Bool, ∏ j, g j (ε j)) = ∏ j, (g j true + g j false) := by
    rw [← Fintype.prod_sum (κ := fun _ : Fin n => Bool) g]
    simp only [Fintype.sum_bool]
  rw [← h0]
  refine le_trans ?_ (add_le_add le_rfl (mul_le_mul_of_nonneg_left hF hη.1))
  rw [Finset.mul_sum, Finset.mul_sum, ← sum_add_distrib]
  exact le_of_eq <| sum_congr rfl fun ε _ => by ring

end Spencer.Harmonic.Rule
