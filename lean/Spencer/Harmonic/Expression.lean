import Spencer.Harmonic.Pade
import Spencer.Harmonic.ExpSound
import Spencer.Harmonic.CostSound

/-! # Connecting a closed interval test with the harmonic inequality -/
noncomputable section
open Set Real

namespace Spencer.Harmonic
namespace ScalarTest

def extra (m V L T K η c r x : ℝ) :=
  let z := 1-x
  let A := T+K*(1-c)+L*(1-c)*(1-c)*z
  let B := (T+K*(1+c)+L*(1+c)*(1+c)*(1+x))*(1+x)
  let b := V * exp (-B)
  let a := exp (-(A*z))
  let w := b - A*avg (A*z)
  let F := 1+z*w
  let g := 2*a*b*r*r/(F*F)
  let D := g/m*(1+g*z)
  let y := discount η D
  w*(6+w*z)/(m*(6+4*(w*z))) - y - y*y/2

theorem check {P : Rule} {T t x c r η H m : ℝ}
    (hx : x < 1) (hm : 0 < m) (hρ : P.ρ x = z x*m)
    (hr : r ∈ Icc (0:ℝ) 1) (hη : 0 ≤ η)
    (hl : 0 < P.ell x) (hq : 0 < P.q x) (hv : P.ell x ≤ P.V x)
    (he : cost m (P.ell x) (P.p x) (P.q x) (P.V x) P.lam P.nu x +
        extra m (P.V x) P.lam T (P.K T t) η c r x ≤ H) : P.Check T t η H x c r := by
  let K := P.K T t
  let A := T+K*(1-c)+P.lam*(1-c)*(1-c)*z x
  let B := (T+K*(1+c)+P.lam*(1+c)*(1+c)*(1+x))*(1+x)

  let b := P.V x * exp (-B)
  let a := exp (-(A*z x))
  let w := b - A * avg (A*z x)
  let F := 1+z x*w
  let g := 2*a*b*r*r/(F*F)
  let D := g/m*(1+g*z x)
  have ha : P.plus T t x c = a := by
    unfold Rule.plus a A K
    congr 1
    ring
  have hb : P.minus T t x c = z x*b := by
    unfold Rule.minus b B K
    rw [mul_assoc]
    congr 3
    ring
  have hb₀ : 0 ≤ b := mul_nonneg (hl.le.trans hv) (exp_pos _).le
  have hw : P.plus T t x c + P.minus T t x c = 1+z x*w := by
    rw [ha,hb]
    unfold a w
    rw [exp_avg]
    ring
  have hw' : -1 < z x*w := by
    have hz : 0 < z x := sub_pos.mpr hx
    have e : 0 < a + z x*b := add_pos_of_pos_of_nonneg (exp_pos _) (mul_nonneg hz.le hb₀)
    rw [ha,hb] at hw
    linarith only [hw,e]
  refine Rule.check_of_excess (m:=m) (g:=g) (D:=D) (y:=discount η D)
    hx hm hρ hr hη hb₀ hb hw ?_ (log_le_pade hw') rfl rfl ?_
  · rw [ha]
  · exact (add_le_add_left (cost_le hx hm hρ hl hq hv) _).trans he

end ScalarTest
namespace I


theorem sound_bonus {e d : ℝ} {E D : I} (he : E.Sound e) (hd : D.Sound d) :
    (bonus E D).Sound (discount e d) := by
  have h2 : (D.byNat 2).Sound (d/2) := by simpa using hd.byNat 2
  have h6 : ((D*D).byNat 6).Sound (d*d/6) := by simpa using (hd.mul hd).byNat 6
  exact he.mul (s1.sub (s1.div (s1.add (hd.mul ((s1.add h2).add h6)))))

theorem sound_expr {m v l t k e c r x : ℝ} {M V L T K E C R X : I}
    (hm : M.Sound m) (hv : V.Sound v) (hl : L.Sound l) (ht : T.Sound t)
    (hk : K.Sound k) (he : E.Sound e) (hc : C.Sound c) (hr : R.Sound r) (hx : X.Sound x) :
    (expr M V L T K E C R X).Sound (ScalarTest.extra m v l t k e c r x) := by
  let hz := s1.sub hx
  let hp := s1.add hx
  let u := s1.sub hc
  let b := s1.add hc
  let A := (ht.add (hk.mul u)).add (((hl.mul u).mul u).mul hz)
  let B := ((ht.add (hk.mul b)).add (((hl.mul b).mul b).mul hp)).mul hp
  let h := hv.mul B.decay
  let a := (A.mul hz).expPair
  let w := h.sub (A.mul a.1)
  let F := s1.add (hz.mul w)
  let g := ((((s2.mul a.2).mul h).mul hr).mul hr).div (F.mul F)

  let D := (g.div hm).mul (s1.add (g.mul hz))
  let y := sound_bonus he D
  let W := w.mul hz
  let value := (w.mul (s6.add W)).div (hm.mul (s6.add (s4.mul W)))
  have result := (value.sub y).sub ((y.mul y).byNat 2)
  rw [Nat.cast_ofNat] at result
  exact result

end Spencer.Harmonic.I

