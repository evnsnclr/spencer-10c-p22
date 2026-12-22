import Spencer.Harmonic.Arithmetic
import Spencer.Harmonic.IntervalSound
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Ring

/-! # Two rational bounds for the natural logarithm -/
noncomputable section
open Set Real Finset
namespace Spencer.Harmonic
namespace ScalarTest

def pade (w : ℝ) := w*(6+w)/(6+4*w)

theorem log_le_pade {w : ℝ} (hw : -1 < w) :
    log (1+w) ≤ pade w := by
  let f (x : ℝ) := pade x - log (1+x)
  let g (x : ℝ) := 4*x^3 / ((1+x)*(6+4*x)^2)
  have der (x : ℝ) (hx : -1 < x) : HasDerivAt f (g x) x := by
    have h : 0 < 1+x := by linarith
    have e : 0 < 6+4*x := by linarith
    have hi := hasDerivAt_id' x
    have d := ((hi.mul (hi.const_add 6)).div ((hi.const_mul 4).const_add 6) e.ne').sub
      ((hi.const_add 1).log h.ne')
    convert d using 1
    all_goals first | rfl | (dsimp [g]; field_simp; ring)
  have zero : f 0 = 0 := by simp [f,pade]

  apply sub_nonneg.mp
  change 0 ≤ f w
  rw [← zero]
  rcases le_total 0 w with hw'|hw'
  · have hm : MonotoneOn f (Icc 0 w) := by
      have h (x : ℝ) (hx : x ∈ Icc (0:ℝ) w) := der x (by linarith [hx.1])
      refine monotoneOn_of_hasDerivWithinAt_nonneg (f' := g) (convex_Icc 0 w)
        (fun x hx => (h x hx).continuousAt.continuousWithinAt)
        (fun x hx => (h x (interior_subset hx)).hasDerivWithinAt) ?_
      intro x hx
      have he := (show x ∈ Icc (0:ℝ) w from interior_subset hx).1
      dsimp [g]
      positivity
    exact hm (left_mem_Icc.mpr hw') (right_mem_Icc.mpr hw') hw'
  · have hm : AntitoneOn f (Icc w 0) := by
      have h (x : ℝ) (hx : x ∈ Icc w 0) := der x (hw.trans_le hx.1)
      refine antitoneOn_of_hasDerivWithinAt_nonpos (f' := g) (convex_Icc w 0)
        (fun x hx => (h x hx).continuousAt.continuousWithinAt)
        (fun x hx => (h x (interior_subset hx)).hasDerivWithinAt) ?_
      intro x hx
      have h₀ : x ∈ Icc w 0 := interior_subset hx
      have he : 0 ≤ 1+x := by linarith [h₀.1]
      exact div_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonneg_of_nonpos (by norm_num) (by
          rw [pow_succ]
          exact mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) h₀.2)) (by positivity)
    exact hm (left_mem_Icc.mpr hw') (right_mem_Icc.mpr hw') hw'


def oddFrac (t : ℝ) (j : ℕ) : ℕ → ℝ
  | 0 => 0
  | k+1 => 1/(↑(2*j+1 : ℕ):ℝ)+t*oddFrac t (j+1) k

def oddSum (t : ℝ) (n : ℕ) := oddFrac (t*t) 0 n

theorem oddFrac_eq (t : ℝ) (j n : ℕ) :
    oddFrac t j n = ∑ i ∈ range n, t^i / (↑(2*(j+i)+1:ℕ) : ℝ) := by
  induction n generalizing j with
  | zero => simp [oddFrac]
  | succ n ih =>
    rw [oddFrac,ih,sum_range_succ',add_comm,Finset.mul_sum]
    simp only [add_zero,pow_zero]
    congr 1
    apply sum_congr rfl
    intro i _
    rw [show j+1+i = j+(i+1) by omega,pow_succ',mul_div_assoc]

theorem log_odd {t : ℝ} (ht : 0 ≤ t) (h : t < 1) (n : ℕ) :
    2*t*oddSum t n ≤ log ((1+t)/(1-t)) := by
  have z := Real.sum_range_le_log_div ht h n
  have e : t*oddSum t n = ∑ i ∈ range n, t^(2*i+1) / (2*(i:ℝ)+1) := by
    rw [oddSum,oddFrac_eq,Finset.mul_sum]
    apply sum_congr rfl
    intro i _
    push_cast
    rw [pow_succ',pow_mul, sq, mul_div_assoc,zero_add]
  rw [mul_assoc,e]
  linarith


theorem log_ratio {a b : ℝ} (ha : 0 < a) (hb : a ≤ b) (n : ℕ) :
    log (a/b) ≤ -2*((b-a)/(b+a))*oddSum ((b-a)/(b+a)) n := by
  have h := ha.trans_le hb
  have hl : 0 ≤ (b-a)/(b+a) := div_nonneg (sub_nonneg.mpr hb) (by positivity)
  have hu : (b-a)/(b+a) < 1 := (div_lt_one (by positivity)).mpr (by linarith)
  have e : (1+(b-a)/(b+a))/(1-(b-a)/(b+a)) = b/a := by
    apply (div_eq_iff (sub_pos.mpr hu).ne').mpr
    field_simp
    ring
  have z := log_odd hl hu n
  rw [e,Real.log_div h.ne' ha.ne'] at z
  rw [Real.log_div ha.ne' h.ne']
  linarith

end ScalarTest
namespace I
open ScalarTest

theorem Sound.arc {x : ℝ} {X : I} (hx : X.Sound x) (j n : ℕ) :
    (X.arc j n).Sound (oddFrac x j n) := by
  induction n generalizing j with
  | zero => exact s0
  | succ k ih =>
    rw [I.arc,oddFrac]
    exact (s1.byNat (2*j+1)).add (hx.mul (ih (j+1)))

theorem Sound.logUnit {x : ℝ} {X : I} (hx : X.Sound x) (n : ℕ) :
    (X.logUnit n).Sound (oddSum x n) :=
  (hx.mul hx).arc 0 n

end Spencer.Harmonic.I

