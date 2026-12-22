import Spencer.Closing.Cut
import Spencer.Global.BivarOps
import Spencer.Offset.P19Data
import Spencer.Global.BivarCalculus
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-! # Derivatives of the four polynomial profiles and values at their joins -/

noncomputable section
namespace Spencer.Offset.P19
open Global.Bivar

theorem dpc (t : ℝ) : HasDerivAt pc (1 / (b - a)) t :=
  ((hasDerivAt_id' t).sub_const a).div_const (b - a)

theorem dp (t : ℝ) : HasDerivAt p (p' t) t := by
  unfold p p'
  convert ((hasDerivAt_ueval pnum (pc t)).comp t (dpc t)).div_const PD using 1
  all_goals first | rfl | simp only [div_eq_mul_inv, mul_inv_rev]; ring

theorem ddp (t : ℝ) : HasDerivAt p' (p'' t) t := by
  unfold p' p''
  convert ((hasDerivAt_ueval (ud pnum) (pc t)).comp t (dpc t)).div_const
    (PD * (b - a)) using 1
  all_goals first | rfl | simp only [div_eq_mul_inv, mul_inv_rev, ← inv_pow]; ring

def rval (a d : ℤ) : U → ℤ
  | [] => 0
  | c :: q => c * d^(q.length+1) + a * rval a d q

theorem rval_eq (a d : ℤ) (hd : 0 < (d : ℝ)) (q : U) :
    (rval a d q : ℝ) = (d:ℝ)^q.length * ueval q (a/d) := by
  induction q with
  | nil => simp [rval,ueval]
  | cons c q ih =>
    rw [rval,List.length_cons,ueval,Int.cast_add,Int.cast_mul,Int.cast_mul,ih,Int.cast_pow,pow_succ]
    field_simp

private theorem zero_at (n : ℤ) (t : ℝ) (ht : pc t = n / (847:ℝ))
    (w : U) (hw : rval n 847 w = 0) : ueval w (pc t) = 0 := by
  have hz := rval_eq n 847 (by norm_num) w
  rw [hw,Int.cast_zero] at hz
  have hx := (mul_eq_zero.mp hz.symm).resolve_left (by positivity)
  rw [ht]
  norm_num at hx
  exact hx

private theorem match_at (n : ℤ) (t : ℝ) (ht : pc t = n / (847:ℝ))
    (w v : U) (hw : rval n 847 (usub w v) = 0) : ueval w (pc t) = ueval v (pc t) := by
  have hz := zero_at n t ht _ hw
  rwa [ueval_sub,sub_eq_zero] at hz

private theorem split_deriv {s : ℝ} {f g f' g' : ℝ → ℝ}
    (hf : ∀ x, HasDerivAt f (f' x) x) (hg : ∀ x, HasDerivAt g (g' x) x)
    (h₀ : f s = g s) (h₁ : f' s = g' s) (x : ℝ) :
    HasDerivAt (fun y => if y ≤ s then f y else g y)
      (if x ≤ s then f' x else g' x) x := by
  have h := ((Spencer.Closing.cutoff_deriv (l := s)
    (f := fun y => f y - g y) (f' := fun y => f' y - g' y)
    (fun y => (hf y).sub (hg y)) (sub_eq_zero.mpr h₀) (sub_eq_zero.mpr h₁) x).add (hg x))
  convert h using 1 <;> try rfl
  · funext y; by_cases hy : y ≤ s <;> simp [Closing.cutoff, hy]
  · by_cases hy : x ≤ s <;> simp [Closing.cutoff, hy]

private theorem span_deriv (F G : U → ℝ → ℝ) (f g h : U)
    (hp : ∀ w x, HasDerivAt (F w) (G w x) x)
    (h₀ : F f c = F g c) (h₁ : G f c = G g c)
    (h₂ : F g m = F h m) (h₃ : G g m = G h m) (t : ℝ) :
    HasDerivAt (fun x => F (span f g h x) x) (G (span f g h t) t) t := by
  have hc : c ≤ m := by norm_num [c,m]
  have hgm := split_deriv (s := m) (hp g) (hp h) h₂ h₃
  have hx := split_deriv (s := c) (f := F f) (f' := G f)
    (g := fun x => if x ≤ m then F g x else F h x)
    (g' := fun x => if x ≤ m then G g x else G h x)
    (hp f) hgm (by simpa only [if_pos hc]) (by simpa only [if_pos hc]) t
  convert hx using 1
  · funext y; unfold span; split_ifs <;> rfl
  · unfold span; split_ifs <;> rfl

private theorem join0 (f g h : U)
    (h₀ : ueval f (pc c) = ueval g (pc c))
    (h₁ : ueval (ud f) (pc c) = ueval (ud g) (pc c))
    (h₂ : ueval g (pc m) = ueval h (pc m))
    (h₃ : ueval (ud g) (pc m) = ueval (ud h) (pc m)) (t : ℝ) :
    HasDerivAt (fun x => ueval (span f g h x) (pc x) / UD)
      (ueval (ud (span f g h t)) (pc t) / (UD * (b - a))) t := by
  apply span_deriv (fun w x => ueval w (pc x) / UD)
    (fun w x => ueval (ud w) (pc x) / (UD * (b - a))) f g h
  · intro w x
    convert ((hasDerivAt_ueval w (pc x)).comp x (dpc x)).div_const UD using 1
    all_goals first | rfl | simp only [div_eq_mul_inv, mul_inv_rev]; ring
  all_goals simp only [h₀,h₁,h₂,h₃]

private theorem join1 (f g h : U)
    (h₀ : ueval (ud f) (pc c) = ueval (ud g) (pc c))
    (h₁ : ueval (ud (ud f)) (pc c) = ueval (ud (ud g)) (pc c))
    (h₂ : ueval (ud g) (pc m) = ueval (ud h) (pc m))
    (h₃ : ueval (ud (ud g)) (pc m) = ueval (ud (ud h)) (pc m)) (t : ℝ) :
    HasDerivAt (fun x => ueval (ud (span f g h x)) (pc x) / (UD * (b - a)))
      (ueval (ud (ud (span f g h t))) (pc t) / (UD * (b - a)^2)) t := by
  apply span_deriv (fun w x => ueval (ud w) (pc x) / (UD * (b - a)))
    (fun w x => ueval (ud (ud w)) (pc x) / (UD * (b - a)^2)) f g h
  · intro w x
    convert ((hasDerivAt_ueval (ud w) (pc x)).comp x (dpc x)).div_const
      (UD * (b - a)) using 1
    all_goals first | rfl | simp only [div_eq_mul_inv, mul_inv_rev, ← inv_pow]; ring
  all_goals simp only [h₀,h₁,h₂,h₃]

set_option maxHeartbeats 1000000

private theorem uc0 : ueval unumLeft (pc c) = ueval unumBoth (pc c) :=
  match_at 77 c (by norm_num [pc,a,b,c]) _ _ (by decide +kernel)

private theorem uc1 : ueval (ud unumLeft) (pc c) = ueval (ud unumBoth) (pc c) :=
  match_at 77 c (by norm_num [pc,a,b,c]) _ _ (by decide +kernel)

private theorem uc2 : ueval (ud (ud unumLeft)) (pc c) = ueval (ud (ud unumBoth)) (pc c) :=
  match_at 77 c (by norm_num [pc,a,b,c]) _ _ (by decide +kernel)

private theorem um0 : ueval unumBoth (pc m) = ueval unumOuter (pc m) :=
  match_at 223 m (by norm_num [pc,a,b,m]) _ _ (by decide +kernel)

private theorem um1 : ueval (ud unumBoth) (pc m) = ueval (ud unumOuter) (pc m) :=
  match_at 223 m (by norm_num [pc,a,b,m]) _ _ (by decide +kernel)

private theorem um2 : ueval (ud (ud unumBoth)) (pc m) = ueval (ud (ud unumOuter)) (pc m) :=
  match_at 223 m (by norm_num [pc,a,b,m]) _ _ (by decide +kernel)

theorem du (t : ℝ) : HasDerivAt u (u' t) t :=
  join0 unumLeft unumBoth unumOuter uc0 uc1 um0 um1 t

theorem ddu (t : ℝ) : HasDerivAt u' (u'' t) t :=
  join1 unumLeft unumBoth unumOuter uc1 uc2 um1 um2 t

theorem u_zero : u l = 0 := by
  have h₀ : ¬l ≤ c := by norm_num [l,c]
  have h₁ : ¬l ≤ m := by norm_num [l,m]
  rw [u,unum,span,if_neg h₀,if_neg h₁,
    zero_at 547 l (by norm_num [pc,a,b,l]) unumOuter (by decide +kernel),zero_div]

theorem du_zero : u' l = 0 := by
  have h₀ : ¬l ≤ c := by norm_num [l,c]
  have h₁ : ¬l ≤ m := by norm_num [l,m]
  rw [u',unum,span,if_neg h₀,if_neg h₁,
    zero_at 547 l (by norm_num [pc,a,b,l]) (ud unumOuter) (by decide +kernel),zero_div]

theorem ddu_zero : u'' l = 0 := by
  have h₀ : ¬l ≤ c := by norm_num [l,c]
  have h₁ : ¬l ≤ m := by norm_num [l,m]
  rw [u'',unum,span,if_neg h₀,if_neg h₁,
    zero_at 547 l (by norm_num [pc,a,b,l]) (ud (ud unumOuter)) (by decide +kernel),zero_div]

private theorem hc0 : ueval hnumLeft (pc c) = ueval hnumBoth (pc c) :=
  match_at 77 c (by norm_num [pc,a,b,c]) _ _ (by decide +kernel)

private theorem hc1 : ueval (ud hnumLeft) (pc c) = ueval (ud hnumBoth) (pc c) :=
  match_at 77 c (by norm_num [pc,a,b,c]) _ _ (by decide +kernel)

private theorem hc2 : ueval (ud (ud hnumLeft)) (pc c) = ueval (ud (ud hnumBoth)) (pc c) :=
  match_at 77 c (by norm_num [pc,a,b,c]) _ _ (by decide +kernel)

private theorem hm0 : ueval hnumBoth (pc m) = ueval hnumOuter (pc m) :=
  match_at 223 m (by norm_num [pc,a,b,m]) _ _ (by decide +kernel)

private theorem hm1 : ueval (ud hnumBoth) (pc m) = ueval (ud hnumOuter) (pc m) :=
  match_at 223 m (by norm_num [pc,a,b,m]) _ _ (by decide +kernel)

private theorem hm2 : ueval (ud (ud hnumBoth)) (pc m) = ueval (ud (ud hnumOuter)) (pc m) :=
  match_at 223 m (by norm_num [pc,a,b,m]) _ _ (by decide +kernel)

theorem dh (t : ℝ) : HasDerivAt h (h' t) t :=
  join0 hnumLeft hnumBoth hnumOuter hc0 hc1 hm0 hm1 t

theorem ddh (t : ℝ) : HasDerivAt h' (h'' t) t :=
  join1 hnumLeft hnumBoth hnumOuter hc1 hc2 hm1 hm2 t

theorem h_zero : h l = 0 := by
  have h₀ : ¬l ≤ c := by norm_num [l,c]
  have h₁ : ¬l ≤ m := by norm_num [l,m]
  rw [h,hnum,span,if_neg h₀,if_neg h₁,
    zero_at 547 l (by norm_num [pc,a,b,l]) hnumOuter (by decide +kernel),zero_div]

theorem dh_zero : h' l = 0 := by
  have h₀ : ¬l ≤ c := by norm_num [l,c]
  have h₁ : ¬l ≤ m := by norm_num [l,m]
  rw [h',hnum,span,if_neg h₀,if_neg h₁,
    zero_at 547 l (by norm_num [pc,a,b,l]) (ud hnumOuter) (by decide +kernel),zero_div]

theorem ddh_zero : h'' l = 0 := by
  have h₀ : ¬l ≤ c := by norm_num [l,c]
  have h₁ : ¬l ≤ m := by norm_num [l,m]
  rw [h'',hnum,span,if_neg h₀,if_neg h₁,
    zero_at 547 l (by norm_num [pc,a,b,l]) (ud (ud hnumOuter)) (by decide +kernel),zero_div]

private theorem jc0 : ueval jnumLeft (pc c) = ueval jnumBoth (pc c) :=
  match_at 77 c (by norm_num [pc,a,b,c]) _ _ (by decide +kernel)

private theorem jc1 : ueval (ud jnumLeft) (pc c) = ueval (ud jnumBoth) (pc c) :=
  match_at 77 c (by norm_num [pc,a,b,c]) _ _ (by decide +kernel)

private theorem jc2 : ueval (ud (ud jnumLeft)) (pc c) = ueval (ud (ud jnumBoth)) (pc c) :=
  match_at 77 c (by norm_num [pc,a,b,c]) _ _ (by decide +kernel)

private theorem jm0 : ueval jnumBoth (pc m) = ueval jnumOuter (pc m) :=
  match_at 223 m (by norm_num [pc,a,b,m]) _ _ (by decide +kernel)

private theorem jm1 : ueval (ud jnumBoth) (pc m) = ueval (ud jnumOuter) (pc m) :=
  match_at 223 m (by norm_num [pc,a,b,m]) _ _ (by decide +kernel)

private theorem jm2 : ueval (ud (ud jnumBoth)) (pc m) = ueval (ud (ud jnumOuter)) (pc m) :=
  match_at 223 m (by norm_num [pc,a,b,m]) _ _ (by decide +kernel)

theorem dj (t : ℝ) : HasDerivAt j (j' t) t :=
  join0 jnumLeft jnumBoth jnumOuter jc0 jc1 jm0 jm1 t

theorem ddj (t : ℝ) : HasDerivAt j' (j'' t) t :=
  join1 jnumLeft jnumBoth jnumOuter jc1 jc2 jm1 jm2 t

theorem j_zero : j l = 0 := by
  have h₀ : ¬l ≤ c := by norm_num [l,c]
  have h₁ : ¬l ≤ m := by norm_num [l,m]
  rw [j,jnum,span,if_neg h₀,if_neg h₁,
    zero_at 547 l (by norm_num [pc,a,b,l]) jnumOuter (by decide +kernel),zero_div]

theorem dj_zero : j' l = 0 := by
  have h₀ : ¬l ≤ c := by norm_num [l,c]
  have h₁ : ¬l ≤ m := by norm_num [l,m]
  rw [j',jnum,span,if_neg h₀,if_neg h₁,
    zero_at 547 l (by norm_num [pc,a,b,l]) (ud jnumOuter) (by decide +kernel),zero_div]

theorem ddj_zero : j'' l = 0 := by
  have h₀ : ¬l ≤ c := by norm_num [l,c]
  have h₁ : ¬l ≤ m := by norm_num [l,m]
  rw [j'',jnum,span,if_neg h₀,if_neg h₁,
    zero_at 547 l (by norm_num [pc,a,b,l]) (ud (ud jnumOuter)) (by decide +kernel),zero_div]

theorem join : -k*p b < p' b := by
  have hn : pnum.sum = 48415959680 := by decide +kernel
  have hd : (ud pnum).sum = -886833182930 := by decide +kernel
  have h : pc b = 1 := by norm_num [pc,a,b]
  rw [p,p',h,ueval_one,ueval_one,hn,hd]
  norm_num [a,b,k,PD]

end Spencer.Offset.P19
