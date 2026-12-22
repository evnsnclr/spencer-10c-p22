import Spencer.Global.R295.Descent
import Spencer.Legendre.Data

/-!
# The Euclidean frame at the shifted resource

The physical curvature constant γ is explicit. We retain the original
profile, active-coordinate frame and coordinate paths, changing only the
row scale and the additive constant in the resource.
-/
open Filter Set Topology Finset Module
noncomputable section
namespace Spencer.Offset
open Global (Jet)
open Global.R295 (Profile cube)
open Global.R295.Profile (Active Space)
open Legendre (d)

def Curvature (R : Profile) (γ : ℝ) : Prop :=
  ∀ x : ℝ, |x| < 1 → 2*γ ≤ R.M x * (1-R.ρ x)

variable {n : ℕ} (R : Profile) (γ : ℝ)
  (A : Matrix (Fin n) (Fin n) ℝ) (u x : Fin n → ℝ)

def level := R.value x - 0.13/n

def shifted (i : Fin n) :=
  Real.sqrt (γ / n) * ∑ j, A i j * (x j-u j)

def vec (i : Fin n) : Space x := WithLp.toLp 2 fun j : Active x =>
  Real.sqrt (γ / n) * A i j * R.scale n (x j)

theorem cont_level : Continuous (level R (n := n)) :=
  R.cont_value.sub continuous_const

theorem cont_shifted (i : Fin n) : Continuous (fun x => shifted γ A u x i) := by
  unfold shifted
  fun_prop

@[simp] theorem shifted_at (i : Fin n) : shifted γ A u u i = 0 := by
  simp [shifted]

theorem level_le : level R x ≤ R.value x :=
  sub_le_self _ (by positivity)

theorem level_eq (hn : 0 < n) :
    (n:ℝ)*level R x = n*R.value x - 0.13 := by
  rw [level,mul_sub,mul_div_cancel₀ _ (by positivity : (n:ℝ) ≠ 0)]

theorem resource_eq (hn : 0 < n) :
    ∑ j, R.ρ (x j) = 1.13 + n*level R x := by
  rw [level_eq R x hn,Profile.value,mul_div_cancel₀ _ (by positivity : (n:ℝ) ≠ 0)]
  ring

theorem accounting (hn : 0 < n) (hx : x ∈ cube n) :
    (finrank ℝ (Space x) : ℝ) - 1 - 0.13 - n*level R x =
      ∑ j : Active x, (1 - R.ρ (x j)) := by
  rw [level_eq R x hn, ← R.accounting x hn hx]
  ring

theorem dimension (hn : 0 < n) (hx : x ∈ cube n) :
    d*(1.13+n*level R x) ≤ (finrank ℝ (Space x) : ℝ) - 1 - 0.13 - n*level R x := by
  have hmin : (finrank ℝ (Space x) : ℝ) * (1 - 0.295) ≤
      (finrank ℝ (Space x) : ℝ) - 1 - 0.13 - n*level R x := by
    rw [accounting R x hn hx,finrank_euclideanSpace]
    have h : (∑ _j : Active x, (1 - 0.295 : ℝ)) ≤
        ∑ j : Active x, (1 - R.ρ (x j)) :=
      sum_le_sum fun j _ => sub_le_sub_left (R.bound (x j) (hx j)) 1
    simpa only [sum_const,card_univ,nsmul_eq_mul] using h
  unfold d
  linarith only [hmin]

theorem positive (hn : 0 < n) (hx : x ∈ cube n) (hv : 0 < level R x) :
    0 < (finrank ℝ (Space x) : ℝ) - 1 - 0.13 - n*level R x := by
  exact lt_of_lt_of_le (mul_pos (by norm_num [d]) (by positivity)) (dimension R x hn hx)

theorem line_level (hn : 0 < n) (hx : x ∈ cube n) (w : Space x) :
    Jet (fun t => level R (R.line x w t)) (inner ℝ (R.grad x) w) (-2*‖w‖^2) :=
  ((R.line_value x hn hx w).sub (Jet.const (0.13/n))).congr (sub_zero _) (sub_zero _)

theorem vec_budget (hγ : 0 < γ) (hc : Curvature R γ)
    (hn : 0 < n) (hx : x ∈ cube n) (ha : ∀ i j, |A i j| ≤ 1) (i : Fin n) :
    ‖vec R γ A x i‖^2 ≤ (finrank ℝ (Space x) : ℝ) - 1 - 0.13 - n*level R x := by
  rw [accounting R x hn hx, EuclideanSpace.real_norm_sq_eq]
  refine sum_le_sum fun j _ => ?_
  change (Real.sqrt (γ / n) * A i j * R.scale n (x j)) ^ 2 ≤ 1 - R.ρ (x j)
  have hM := R.M_pos j.property
  have hn' : 0 < (n : ℝ) := by positivity
  have hA : A i j ^ 2 ≤ 1 := by
    nlinarith [sq_abs (A i j), ha i j, abs_nonneg (A i j)]
  rw [mul_pow, mul_pow, Real.sq_sqrt (by positivity), R.scale_sq n j.property]
  calc
    _ = (2 * γ / R.M (x j)) * A i j ^ 2 := by field_simp
    _ ≤ (2 * γ / R.M (x j)) * 1 := by gcongr
    _ ≤ 1 - R.ρ (x j) := by
      rw [mul_one,div_le_iff₀ hM,mul_comm (1 - _)]
      exact hc _ j.property

private theorem active_sum (f : Fin n → ℝ) (hf : ∀ j, ¬ |x j| < 1 → f j = 0) :
    (∑ j, f j) = ∑ j : Active x, f j := by
  rw [← sum_filter_of_ne (p := fun j => |x j| < 1)
    (fun j _ hj => by_contra fun h => hj (hf j h))]
  exact Finset.sum_subtype _ (by simp) f

theorem line_shifted (w : Space x) (i : Fin n) (t : ℝ) :
    shifted γ A u (R.line x w t) i =
      shifted γ A u x i + t * inner ℝ (vec R γ A x i) w := by
  unfold shifted Profile.line
  simp only [add_sub_right_comm, mul_add, sum_add_distrib]
  congr 1
  rw [active_sum x (fun j => A i j * (t * R.inc x w j))
    (fun j hj => by simp [Profile.inc,hj]),PiLp.inner_apply,mul_sum,mul_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [R.inch x w j, Real.inner_apply]
  change _ = t * (Real.sqrt (γ / n) * A i j * R.scale n (x j) * w j)
  ring

end Spencer.Offset
