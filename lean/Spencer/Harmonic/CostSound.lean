import Spencer.Harmonic.LogSound

/-! # Entropy per unit of resource without singular endpoint quotients -/

noncomputable section
open Set Real
namespace Spencer.Harmonic
namespace ScalarTest

def cost (m l p q V L ν x : ℝ) :=
  let d := 1+2*x*l
  let v := (V-l)/(V+l)
  let e := p/(1+q)
  let b := -2*q*oddSum e 9/(1+q)
  (l*(b-2*v*oddSum v 20)+L*(d*d/m+4*x*x*l*q)+ν*d)/m

private theorem log_q {q z l : ℝ}
    (hq : 0 < q) (hz : 0 < z) (hl : 0 < l) (eq : q = 1-z*l) :
    q*log q ≤ z*l*(-2*q*oddSum (z*l/(1+q)) 9/(1+q)) := by
  have h := log_ratio hq (show q ≤ 1 by rw [eq]; exact sub_le_self _ (by positivity)) 9
  rw [div_one,show 1-q = z*l by rw [eq]; ring] at h
  exact (mul_le_mul_of_nonneg_left h hq.le).trans_eq (by ring)

private theorem entropy {q z l V : ℝ}
    (hq : 0 < q) (hz : 0 < z) (hl : 0 < l) (hlV : l ≤ V) (eq : q = 1-z*l) :
    z*l*log (l/V) + q*log q ≤ z*l*
      (-2*q*oddSum (z*l/(1+q)) 9/(1+q) -
        2*((V-l)/(V+l))*oddSum ((V-l)/(V+l)) 20) := by
  exact (add_le_add (mul_le_mul_of_nonneg_left (log_ratio hl hlV 20) (mul_pos hz hl).le)
    (log_q hq hz hl eq)).trans_eq (by ring)


theorem cost_le {P : Rule} {x m : ℝ} (hx : x < 1) (hm : 0 < m)
    (he : P.ρ x = z x*m) (hl : 0 < P.ell x) (hq : 0 < P.q x) (hv : P.ell x ≤ P.V x) :
    P.cost x / P.ρ x ≤ cost m (P.ell x) (P.p x) (P.q x) (P.V x) P.lam P.nu x := by
  have hz : 0 < z x := sub_pos.mpr hx
  rw [Rule.cost,he]
  have e := entropy hq hz hl hv rfl
  rw [← Rule.p] at e
  refine (div_le_div_of_nonneg_right (add_le_add_left
    (add_le_add_left e _) _) (mul_pos hz hm).le).trans_eq ?_
  unfold Rule.mean Rule.variance Rule.p cost
  field_simp

end ScalarTest
namespace I

theorem sound_cost {m l p q V L ν x : ℝ} {M E P Q W A B X : I}
    (hm : M.Sound m) (he : E.Sound l) (hp : P.Sound p) (hq : Q.Sound q)
    (hv : W.Sound V) (hL : A.Sound L) (hν : B.Sound ν) (hx : X.Sound x) :
    (upperCost M E P Q W A B X).Sound (ScalarTest.cost m l p q V L ν x) := by
  let hd := s1.add ((s2.mul hx).mul he)
  let ht := (hv.sub he).div (hv.add he)
  let hy := hp.div (s1.add hq)
  let hb := ((s2.neg.mul hq).mul (hy.logUnit 9)).div (s1.add hq)
  exact (((he.mul (hb.sub ((s2.mul ht).mul (ht.logUnit 20)))).add
    (hL.mul (((hd.mul hd).div hm).add ((((s4.mul hx).mul hx).mul he).mul hq)))).add
    (hν.mul hd)).div hm

end Spencer.Harmonic.I

