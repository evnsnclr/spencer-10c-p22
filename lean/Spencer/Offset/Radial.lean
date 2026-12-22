import Spencer.Offset.Mass
import Spencer.Global.Jet

/-!
# The variable-resource entrance to the homogeneous terminal phase

At each fixed center the product t²Y_e(t) decreases. Taking the center
of the lower resource point after this comparison handles all signed
margins at once.
-/
open Filter Set Topology
noncomputable section
namespace Spencer.Offset.Barrier
open Legendre (Base center d)
open Global (Jet)

variable (m : Barrier)

lemma Y_le {t : ℝ} (ht : m.a ≤ t) (e : ℝ) : m.toBase.Y e t ≤ m.p t := by
  have hl := m.dual t ht
  have hx := m.J_pos t ht
  have hs := sq_nonneg (m.h t - e * m.toBase.J t)
  apply (mul_le_mul_iff_left₀ hx).mp
  unfold Base.Y Base.YF
  unfold Base.J at *
  linarith only [hl,hs]

variable {e : ℝ} (he : e ∈ Icc (-m.E) m.E)
include he
open SignType in
private lemma improve_right {t y : ℝ} (ht : m.a ≤ t) (hy : t < y) :
    ∃ u ∈ Icc t y, m.toBase.Y e u*u^2 < m.toBase.Y e t*t^2 := by
  have ht₀ := m.a_pos.trans_le ht
  have hj := Jet.affine t 1
  obtain ⟨g₀,hg₀,hg,_,hjet,_⟩ := m.support _ _ _ hj e
  simp only [add_zero,mul_one] at hg₀ hg hjet
  let f := fun x => m.toBase.YF e (t+x) (g₀ x)
  have hf : f 0 = m.toBase.Y e t := by simp [f,hg₀,Base.Y]
  have ha : ∀ᶠ x in 𝓝 0, m.toBase.Y e (t+x) ≤ f x := by
    have h₁ : 0 < 1 - e := by linarith [m.E_small,he.2]
    have h₂ : 0 < 1 + e := by linarith [m.E_small,he.1]
    have h₃ : 0 < 1 - e^2/2 := by linarith only [mul_pos h₁ h₂]
    filter_upwards [hg] with x hx
    unfold f Base.Y Base.YF
    linarith only [mul_nonneg (sub_nonneg.mpr hx) h₃.le]
  have hp : HasDerivAt f (m.toBase.dY e t) 0 := hjet.first
  let g := fun x => f x*(t+x)^2 - m.toBase.Y e t*t^2
  have hd : deriv g 0 < 0 := by
    have hu := ((hasDerivAt_id' (0:ℝ)).const_add t).pow 2
    have hg := (hp.fun_mul hu).sub_const (m.toBase.Y e t*t^2)
    rw [show deriv g 0 = _ from hg.deriv]
    simp only [hf,Pi.pow_apply,add_zero,mul_one,Nat.cast_ofNat,Nat.reduceSub,pow_one]
    have hs := m.S_pos e he t ht
    unfold Base.S at hs
    linarith only [mul_pos ht₀ hs]
  have hg : g 0 = 0 := by simp [g,hf]
  have hp' := eventually_nhdsWithin_sign_eq_of_deriv_neg hd hg
  have hr : ∀ᶠ x in 𝓝[>] (0:ℝ), x < y - t :=
    (gt_mem_nhds (sub_pos.mpr hy) : ∀ᶠ x in 𝓝 (0:ℝ), x < y-t).filter_mono nhdsWithin_le_nhds
  have hr₀ : ∀ᶠ x in 𝓝[>] (0:ℝ), 0 < x := self_mem_nhdsWithin
  obtain ⟨x,hx,hx',hs,hl⟩ := (hr.and (hr₀.and
    ((hp'.filter_mono nhdsWithin_le_nhds).and (ha.filter_mono nhdsWithin_le_nhds)))).exists
  change 0 < x at hx'
  have hh := sign_eq_neg_one_iff.mp (hs.trans (sign_neg (sub_neg.mpr hx')))
  exact ⟨t+x,⟨by linarith,by linarith⟩,(mul_le_mul_of_nonneg_right hl
    (sq_nonneg _)).trans_lt (sub_neg.mp hh)⟩

theorem radial_anti : AntitoneOn (fun t => m.toBase.Y e t*t^2) (Ici m.a) := by
  intro x hx y _ hxy
  let g := fun t => m.toBase.Y e t*t^2
  have hc : Continuous g := by
    have hY : Continuous (m.toBase.Y e) :=
      (((m.p_cont.sub m.u_cont).add (continuous_const.mul m.h_cont))).sub
        ((continuous_const.mul (m.p_cont.add m.j_cont)).div_const 2)
    exact hY.mul (continuous_id.pow 2)
  obtain ⟨z,hz,hm⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.mpr hxy) hc.continuousOn
  have hxz : g z ≤ g x := hm (left_mem_Icc.mpr hxy)
  rcases hz.2.eq_or_lt with he|hl
  · exact he ▸ hxz
  · obtain ⟨u,hu,hlt⟩ := m.improve_right he (le_trans hx hz.1) hl
    exact False.elim (hlt.not_ge (hm (show u ∈ Icc x y from ⟨hz.1.trans hu.1,hu.2⟩)))


lemma radial_step {c v w : ℝ} (hv : 0 < v) (hw : v ≤ w)
    (hd : m.a ≤ c/√w) :
    m.a ≤ c/√v ∧ m.toBase.Y e (c/√v) * w ≤ m.toBase.Y e (c/√w) * v := by
  have hw' := hv.trans_le hw
  have hc : 0 < c := by simpa using (lt_div_iff₀ (Real.sqrt_pos.mpr hw')).mp (m.a_pos.trans_le hd)
  have hl : c/√w ≤ c/√v :=
    div_le_div_of_nonneg_left hc.le (Real.sqrt_pos.mpr hv) (Real.sqrt_le_sqrt hw)
  refine ⟨hd.trans hl,?_⟩
  have ht := m.radial_anti he hd (hd.trans hl) hl
  dsimp only at ht
  rw [div_pow,div_pow,Real.sq_sqrt hv.le,Real.sq_sqrt hw'.le] at ht
  field_simp at ht
  simpa only [mul_comm v] using ht

omit he in
/-- Rescale all signed margins to any smaller positive resource. The
empirical parameter at the new resource is used for both scores. -/
theorem shrink {ι : Type*} [Fintype ι] [Nonempty ι] (y : ι → ℝ) {v w : ℝ}
    (hv : 0 < v) (hw : v ≤ w)
    (hd : ∀ i, m.a ≤ y i / √w) :
    (∀ i, m.a ≤ y i / √v) ∧ m.cost v y ≤ m.cost w y := by
  have hw' := hv.trans_le hw
  have h0 : (0:ℝ) ∈ Icc (-m.E) m.E := ⟨neg_nonpos.mpr m.E_pos.le,m.E_pos.le⟩
  have ha (i : ι) := (m.radial_step h0 hv hw (hd i)).1
  let E := m.avg (fun i => y i / √v)
  have he : E ∈ Icc (-m.E) m.E := m.avg_mem ha
  refine ⟨ha, (div_le_div_iff₀ hv hw').mpr ?_⟩
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (m.score_lower E hd) hv.le)
  unfold score
  rw [Finset.sum_mul,Finset.sum_mul]
  exact Finset.sum_le_sum fun i _ => (m.radial_step he hv hw (hd i)).2

end Spencer.Offset.Barrier
