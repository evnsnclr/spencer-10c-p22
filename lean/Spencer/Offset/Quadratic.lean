import Spencer.Offset.P19Data
import Spencer.Global.BivarBox
import Spencer.Global.BivarOps
open Set
namespace Spencer.Offset.P19
open Global.Bivar
def curvature (f : U) := ud (ud f)
def slope (f : U) := usub (uscale (-1694) f) (umul [253,847] (ud f))
def ctrl (F : U → U) (u h j : U) (i k : ℤ) : U :=
  let p := uscale weight (F pnum)
  uadd (uscale 80000 (usub p (F u)))
    (uadd (uscale i (F h)) (uscale k (uadd p (F j))))
def cert (F : U → U) (u h j : U) (x : ℝ) : Prop :=
  0 < ueval (ctrl F u h j (-6800) (-289)) x ∧
  0 < ueval (ctrl F u h j 0 289) x ∧
  0 < ueval (ctrl F u h j 6800 (-289)) x

theorem interpolate (x y z e : ℝ) (he : e ∈ Icc (-E) E)
    (hm : 0 < 80000*x + (-6800*y + -289*z))
    (hc : 0 < 80000*x + (0*y + 289*z))
    (hp : 0 < 80000*x + (6800*y + -289*z)) :
    0 < x + e*y - e^2*z/2 := by
  have ht : 0 ≤ (17-200*e)*(17+200*e) := by
    norm_num [E,mem_Icc] at he
    exact mul_nonneg (by linarith) (by linarith)
  have eq : 92480000*(x+e*y-e^2*z/2) =
      (17-200*e)^2*(80000*x+(-6800*y + -289*z)) +
      2*((17-200*e)*(17+200*e))*(80000*x+(0*y+289*z)) +
      (17+200*e)^2*(80000*x+(6800*y + -289*z)) := by ring
  rcases le_total e 0 with h|h
  · have h1 := mul_pos (pow_pos (show 0 < 17-200*e by linarith) 2) hm
    linarith only [eq,h1,mul_nonneg ht hc.le,mul_nonneg (sq_nonneg (17+200*e)) hp.le]
  · have h1 := mul_pos (pow_pos (show 0 < 17+200*e by linarith) 2) hp
    linarith only [eq,h1,mul_nonneg ht hc.le,mul_nonneg (sq_nonneg (17-200*e)) hm.le]

theorem from_cert {F : U → U} {u h j : U} {x : ℝ} (hv : cert F u h j x)
    (e : ℝ) (he : e ∈ Icc (-E) E) :
    0 < (weight:ℝ)*ueval (F pnum) x - ueval (F u) x + e*ueval (F h) x -
      e^2*((weight:ℝ)*ueval (F pnum) x + ueval (F j) x)/2 := by
  simp only [cert,ctrl,ueval_scale,ueval_add,ueval_sub,Int.cast_neg,Int.cast_zero,
    Int.cast_ofNat] at hv
  exact interpolate _ _ _ _ he hv.1 hv.2.1 hv.2.2
end Spencer.Offset.P19
