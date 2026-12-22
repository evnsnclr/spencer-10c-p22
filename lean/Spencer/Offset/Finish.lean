import Spencer.Offset.Descent
import Spencer.Offset.Endpoint
import Spencer.Offset.Radial
import Spencer.Offset.Switch
import Spencer.Closing.Fourth
import Spencer.Linear.Columns

/-!
# The shifted-resource terminal argument

The score is first rescaled from the early level. If the physical resource
is already small, the harmonic estimate applies immediately. Otherwise the
terminal minimum discharges the remaining resource.
-/
open Set Finset
noncomputable section
namespace Spencer.Offset
open Global.R295 (Profile cube)
open Harmonic (Scalar)
open Harmonic.S1130 (rule)
open Legendre (margins)

variable {n : ℕ} (m : Barrier) (R : Profile) (γ : ℝ)
  (A : Matrix (Fin n) (Fin n) ℝ) (u : Fin n → ℝ) {C v : ℝ}

theorem Barrier.finish (hγ : 0 < γ) (hcurv : Curvature R γ) (hs : Scalar (rule γ))
    (hn : 0 < n) (ha : ∀ i j, |A i j| ≤ 1) (hv : 0.75/(n:ℝ) ≤ v)
    (x : Fin n → ℝ) (hx : x ∈ cube n) (hvx : R.value x ≤ v)
    (ht : ∀ i, m.a ≤ margins (C*√γ) (shifted γ A u x) i / √v)
    (hc : m.cost v (margins (C*√γ) (shifted γ A u x)) < n) :
    ∃ ε : Fin n → ℝ, (∀ j, ε j = 1 ∨ ε j = -1) ∧
      ∀ i, |∑ j, A i j * (ε j - u j)| ≤ C*√(n:ℝ) := by
  have : Nonempty (Fin n) := ⟨⟨0,hn⟩⟩
  have hlo : 0 < 0.75/(n:ℝ) := by positivity
  rcases le_total (level R x) (0.75/(n:ℝ)) with h | h
  · obtain ⟨ht',hc'⟩ := m.shrink _ hlo hv ht
    exact m.round_shift R γ A u x C hγ hs hn ha hx h ht' (hc'.trans_lt hc)
  have hupper := (level_le R x).trans hvx
  obtain ⟨ht',hc'⟩ := m.shrink _ (hlo.trans_le h) hupper ht
  obtain ⟨z,hz,hv',ho,he⟩ := m.descend R γ A u (C*√γ) (hi := v) hγ hcurv hn ha hlo
    ⟨x,hx,⟨h,hupper⟩,ht',hc'.trans_lt hc⟩
  exact m.round_shift R γ A u z C hγ hs hn ha hz hv'.le ho he

/-- The only condition on the early motion is its conventional switch
estimate at the old resource value. Orders below eighteen use the
fourth-moment rounding theorem. -/
theorem square_of_early {T H β L b : ℝ} {h : ℝ → ℝ}
    (hγ : 0 < γ) (hcurv : Curvature R γ) (hs : Scalar (rule γ))
    (hC : 2 ≤ C) (hfour : (52:ℝ) ≤ C^4) (hv : 0.75 ≤ 18*v)
    (hβ : β < v) (hT : T^2*v ≤ C^2*γ) (ht : T ≤ b)
    (ha : m.a ≤ T-H) (hH : 0 ≤ H) (hL₀ : 0 ≤ L) (hL : L ≤ v*H^2) (h₀ : h 0 = 0)
    (hswitch : ∀ x ∈ Icc (0:ℝ) H, m.p (T-x) + m.p (min b (T+x)) <
      β + (1-β/v)*h (v*x^2/L))
    (hearly : ∀ {k : ℕ}, 18 ≤ k → ∀ B : Matrix (Fin k) (Fin k) ℝ,
      (∀ i j, |B i j| ≤ 1) → ∀ y ∈ cube k, v < R.value y →
      ∃ z ∈ cube k, R.value z = v ∧ (∀ i, (shifted γ B y z i)^2 ≤ L) ∧
        (∑ i, h ((shifted γ B y z i)^2 / L)) ≤ k*v)
    (k : ℕ) : Linear.Bound k k (C*√(k:ℝ)) := by
  intro B hb y hy
  by_cases hl : 18 ≤ k
  · have hk : (18:ℝ) ≤ k := by exact_mod_cast hl
    have hv' : 0 < v := by linarith only [hv]
    have hlow : 0.75/(k:ℝ) ≤ v := by
      rw [div_le_iff₀ (by linarith : 0 < (k:ℝ))]
      nlinarith only [hv,hk,hv']
    have hstart : ∃ z ∈ cube k, R.value z ≤ v ∧ (∀ i, (shifted γ B y z i)^2 ≤ L) ∧
        (∑ i, h ((shifted γ B y z i)^2 / L)) ≤ k*v := by
      rcases le_or_gt (R.value y) v with h | h
      · refine ⟨y,hy,h,by simpa using fun _ : Fin k => hL₀,?_⟩
        simpa [h₀] using (show (0:ℝ) ≤ k*v by positivity)
      obtain ⟨z,hz,he,ho,hc⟩ := hearly hl B hb y hy h
      exact ⟨z,hz,he.le,ho,hc⟩
    obtain ⟨z,hz,he,ho,hc⟩ := hstart
    have hC' : 0 < C := by linarith only [hC]
    have hh : T ≤ C * √γ / √v := by
      rw [le_div_iff₀ (Real.sqrt_pos.mpr hv')]
      refine le_of_sq_le_sq ?_ (by positivity)
      rw [mul_pow,mul_pow C,Real.sq_sqrt hv'.le,Real.sq_sqrt hγ.le]
      exact hT
    obtain ⟨h1,h2⟩ := m.transfer (by omega) hv' hβ hh ht ha hH hL hswitch
      (shifted γ B y z) ho hc
    exact m.finish R γ B y hγ hcurv hs (by omega) hb hlow z hz he h1 h2
  have hk : (k:ℝ) ≤ 17 := by exact_mod_cast (show k ≤ 17 by omega)
  exact Linear.fourthBound B hb y hy (by linarith) (by linarith)

end Spencer.Offset
