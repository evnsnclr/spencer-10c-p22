import Spencer.Offset.Frame
import Spencer.Offset.Mass
import Spencer.Legendre.Margins
import Spencer.Harmonic.Vertex

/-!
# Passing the terminal score to harmonic rounding

The threshold for each signed row includes its value at the original
fractional point. The physical resource may already be strictly below
the prescribed stopping level.
-/
noncomputable section
open Real Finset Set
namespace Spencer.Offset
open Global.R295 (Profile cube)
open Harmonic (Scalar)
open Harmonic.S1130 (rule Q)
open Legendre (margins)

namespace Barrier

theorem score_round (m : Barrier) {ι : Type*} [Fintype ι] [Nonempty ι] {t : ι → ℝ}
    (ht : ∀ i, m.a ≤ t i) (hs : m.score t < 0.75) :
    (∀ i, 1.42 ≤ t i) ∧ (∑ i, Real.exp (-Q (t i))) < 0.75 := by
  have hsum := (m.score_lower 0 ht).trans_lt hs
  have he : (0:ℝ) ∈ Icc (-m.E) m.E := ⟨neg_nonpos.mpr m.E_pos.le,m.E_pos.le⟩
  have hh (i : ι) : 1.42 ≤ t i := by
    by_contra! hf
    have hle := single_le_sum (f := fun j => m.toBase.Y 0 (t j))
      (fun j _ => (m.Y_pos 0 he _ (ht j)).le) (mem_univ i)
    exact (m.stop (t i) ⟨ht i,hf.le⟩).not_gt (hle.trans_lt hsum)
  exact ⟨hh, (sum_le_sum fun i _ => m.major (t i) (hh i)).trans_lt hsum⟩

end Barrier

variable {n : ℕ} (R : Profile) (γ : ℝ)
  (A : Matrix (Fin n) (Fin n) ℝ) (u x : Fin n → ℝ) (C : ℝ)

theorem resource_bound (hn : 0 < n) (hx : x ∈ cube n) (hv : level R x ≤ 0.75/n) :
    (∑ j, (rule γ).ρ |x j|) ≤ 1 := by
  have hn' : 0 < (n:ℝ) := by positivity
  have hsum : (∑ j, R.ρ (x j)) ≤ 1.13+0.75 := by
    rw [resource_eq R x hn]
    exact add_le_add le_rfl ((mul_le_mul_of_nonneg_left hv hn'.le).trans_eq
      (mul_div_cancel₀ _ hn'.ne'))
  have he (j) : (rule γ).ρ |x j| ≤ R.ρ (x j)/(1.13+0.75) := by
    change (1-|x j|)*((1+|x j|)*(0.295-0.0197*|x j| * |x j|)/(1.13+0.75)) ≤ _
    have hs : |x j| * |x j| = (x j)^2 := by rw [← sq, sq_abs]
    rw [← mul_div_assoc,mul_assoc (0.0197:ℝ),hs,
      ← mul_assoc,show (1-|x j|)*(1+|x j|)=1-(x j)^2 by nlinarith only [hs]]
    exact div_le_div_of_nonneg_right (R.lower _ (hx j)) (by norm_num)
  refine (sum_le_sum (s := univ) (fun j _ => he j)).trans ?_
  rw [← Finset.sum_div]
  exact (div_le_one (by norm_num : (0:ℝ) < 1.13+0.75)).mpr hsum

private def signed (i : Bool × Fin n) (j : Fin n) :=
  if i.1 then -A i.2 j else A i.2 j

private def threshold (i : Bool × Fin n) := C * √(n:ℝ) + ∑ j, signed A i j * u j

private lemma signed_difference (i : Bool × Fin n) :
    threshold A u C i - (∑ j, signed A i j*x j) =
      margins (C*√(n:ℝ)) (fun k => ∑ j, A k j*(x j-u j)) i := by
  rcases i with ⟨_|_,i⟩ <;>
    simp only [threshold,signed,margins,Bool.false_eq_true,if_true,if_false,mul_sub,
      sum_sub_distrib,neg_mul,sum_neg_distrib] <;> ring

private lemma scales (hγ : 0 < γ) (hn : 0 < n) :
    (rule γ).α * √(0.75/(n:ℝ)) = √(γ/n) ∧
    (rule γ).α * √(n:ℝ) * √(0.75/(n:ℝ)) = √γ := by
  have ha : (rule γ).α = √(γ/0.75) := rfl
  have hn' : (n:ℝ) ≠ 0 := by positivity
  rw [ha,← Real.sqrt_mul (by positivity),
    ← Real.sqrt_mul (by positivity), ← Real.sqrt_mul (by positivity)]
  constructor <;> congr 1 <;> field_simp

private lemma scaled (hγ : 0 < γ) (hn : 0 < n) (i : Bool × Fin n) :
    (rule γ).α * (threshold A u C i - ∑ j, signed A i j*x j) =
      margins (C*√γ) (shifted γ A u x) i / √(0.75/(n:ℝ)) := by
  obtain ⟨h1,h2⟩ := scales γ hγ hn
  apply (eq_div_iff (by positivity : √(0.75/(n:ℝ)) ≠ 0)).mpr
  rw [signed_difference]
  rcases i with ⟨_|_,i⟩ <;>
    simp only [shifted,margins,Bool.false_eq_true,if_true,if_false,← h1,← h2] <;> ring

theorem Barrier.round_shift (m : Barrier) (hγ : 0 < γ) (hs : Scalar (rule γ))
    (hn : 0 < n) (ha : ∀ i j, |A i j| ≤ 1) (hx : x ∈ cube n)
    (hv : level R x ≤ 0.75/n)
    (ht : ∀ i, m.a ≤ margins (C*√γ) (shifted γ A u x) i / √(0.75/(n:ℝ)))
    (hc : m.cost (0.75/(n:ℝ)) (margins (C*√γ) (shifted γ A u x)) < n) :
    ∃ ε : Fin n → ℝ, (∀ j, ε j = 1 ∨ ε j = -1) ∧
      ∀ i, |∑ j, A i j * (ε j - u j)| ≤ C*√(n:ℝ) := by
  have : Nonempty (Fin n) := ⟨⟨0,hn⟩⟩
  have hn' : 0 < (n:ℝ) := by positivity
  unfold Barrier.cost at hc
  rw [div_lt_iff₀ (by positivity),mul_div_cancel₀ _ hn'.ne'] at hc
  obtain ⟨hu,he⟩ := m.score_round ht hc
  have ha' (i : Bool × Fin n) (j : Fin n) : |signed A i j| ≤ 1 := by
    rcases i with ⟨_|_,i⟩ <;> simpa [signed] using ha i j
  obtain ⟨ε,hε,hg⟩ := (rule γ).vertex hs (signed A) ha' x hx
    (resource_bound R γ x hn hx hv) (threshold A u C)
    (by intro i; rw [scaled γ A u x C hγ hn i]; exact hu i)
    (by simp_rw [scaled γ A u x C hγ hn]; exact he)
  refine ⟨ε,hε,fun i => abs_le.mpr ?_⟩
  have hp := sub_nonneg.mpr (hg (false,i))
  have hm := sub_nonneg.mpr (hg (true,i))
  rw [signed_difference] at hp hm
  simp only [margins,Bool.false_eq_true,if_false,if_true] at hp hm
  exact ⟨by linarith only [hm], by linarith only [hp]⟩

end Spencer.Offset
