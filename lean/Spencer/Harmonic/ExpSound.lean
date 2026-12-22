import Spencer.Harmonic.Arithmetic
import Spencer.Harmonic.IntervalSound
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Tactic.Ring

/-! # A small-argument Taylor test followed by argument doubling -/
noncomputable section
open Real Finset
namespace Spencer.Harmonic
namespace ScalarTest

def avg (w : ℝ) := if w = 0 then 1 else (1-exp (-w))/w
def horner (x : ℝ) (j : ℕ) : ℕ → ℝ
  | 0 => 1
  | k+1 => 1 - x * horner x (j+1) k / j

theorem exp_avg (w : ℝ) : exp (-w) = 1-w*avg w := by
  by_cases h : w = 0
  · simp [h]
  rw [avg, if_neg h, mul_div_cancel₀ _ h, sub_sub_cancel]

theorem avg_double (w : ℝ) : avg (w+w) = avg w * (1+exp (-w)) / 2 := by
  by_cases h : w = 0
  · norm_num [avg,h]
  have hw : w+w ≠ 0 := by intro e; apply h; linarith
  rw [avg,avg,if_neg hw,if_neg h,neg_add,exp_add]
  field_simp
  ring

set_option maxHeartbeats 1000000 in
theorem poly (w : ℝ) :
    (∑ i ∈ range 16, (-w)^i / (i.factorial:ℝ)) = 1-w*horner w 2 14 := by
  norm_num [sum_range_succ,Nat.factorial,horner]
  ring


theorem avg_error {w : ℝ} (hw : |w| ≤ 1) :
    |avg w - horner w 2 14| ≤ 150000/(I.S:ℝ) := by
  by_cases h : w = 0
  · norm_num [h,avg,horner,I.S]
  have f := Real.exp_bound (x := -w) (by simpa using hw) (by decide : 0 < 16)
  rw [poly,exp_avg,abs_neg] at f
  have step : 1-w*avg w-(1-w*horner w 2 14) = -w*(avg w-horner w 2 14) := by ring
  rw [step,abs_mul,abs_neg] at f
  apply le_of_mul_le_mul_left _ (abs_pos.mpr h)
  refine f.trans ?_
  have hp : |w|^16 ≤ |w| := by
    simpa [pow_succ] using
      mul_le_mul_of_nonneg_right (pow_le_one₀ (abs_nonneg w) hw (n:=15)) (abs_nonneg w)
  apply mul_le_mul hp _ (by positivity) (abs_nonneg _)
  norm_num [I.S,Nat.factorial]

end ScalarTest
namespace I
open ScalarTest
variable {x : ℝ} {X : I}

theorem Sound.horner (hx : Sound X x) (j n : ℕ) :
    (I.horner X j n).Sound (ScalarTest.horner x j n) := by
  induction n generalizing j with
  | zero => exact s1
  | succ k ih =>
    rw [I.horner,ScalarTest.horner]
    exact s1.sub ((hx.mul (ih (j+1))).byNat j)


theorem sound_twice (k : ℕ) {h e : I} (hs : h.Sound (avg x)) (he : e.Sound (exp (-x))) :
    (twice k h e).1.Sound (avg (2^k*x)) ∧ (twice k h e).2.Sound (exp (-(2^k*x))) := by
  induction k generalizing h e x with
  | zero => simpa [twice] using And.intro hs he
  | succ k ih =>
    rw [twice, show (2:ℝ)^(k+1)*x = 2^k*(x+x) by ring]
    apply ih
    · rw [avg_double]
      simpa using (hs.mul (s1.add he)).byNat 2
    · rw [neg_add,exp_add]
      exact he.mul he

private theorem error_sound (hx : X.Sound x) :
    Sound ⟨-150000,150000,X.ok && decide (-32*S ≤ X.lo) && decide (X.hi ≤ 32*S)⟩
      (avg (x/32) - ScalarTest.horner (x/32) 2 14) := by
  simp only [Sound,Bool.and_eq_true,decide_eq_true_eq]
  rintro ⟨⟨p,l⟩,h⟩
  have lx := (Int.cast_le (R:=ℝ)).mpr l
  have ux := (Int.cast_le (R:=ℝ)).mpr h
  push_cast at lx ux
  have hx' := hx p
  have hr : |x/32| ≤ 1 := by
    rw [abs_le]
    constructor
    · apply le_of_mul_le_mul_right _ S_pos
      linarith [hx'.1]
    · apply le_of_mul_le_mul_right _ S_pos
      linarith [hx'.2]
  have f := (le_div_iff₀ S_pos).mp (avg_error hr)
  rw [← abs_of_pos S_pos, ← abs_mul, abs_le] at f
  simpa using f


theorem Sound.expPair (hx : X.Sound x) :
    (I.expPair X).1.Sound (avg x) ∧ (I.expPair X).2.Sound (exp (-x)) := by
  have hw : (X.byNat 32).Sound (x/32) := by simpa using hx.byNat 32
  have hh := (hw.horner 2 14).add (error_sound hx)
  rw [add_sub_cancel] at hh
  have he := s1.sub (hw.mul hh)
  rw [← exp_avg] at he
  have h := sound_twice 5 hh he
  rw [show (2:ℝ)^5*(x/32)=x by ring] at h
  exact h

theorem Sound.decay (hx : X.Sound x) : X.decay.Sound (exp (-x)) := hx.expPair.2

end Spencer.Harmonic.I

