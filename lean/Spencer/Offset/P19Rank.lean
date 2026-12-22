import Spencer.Offset.P19Box

/-! # Clearing the denominator in the charge for the terminal row moment -/

namespace Spencer.Offset.P19
open Legendre (center d)
open Spencer.Closing hiding Base Barrier center d
open Set Check Global.Bivar


private lemma reserve_rank {r : Region} {c : Rates Form} {x z δ : ℝ} {w : Inputs}
    (hH : 0 ≤ w.H.val x z) (hW : w.vals.W.val x z ≤ δ)
    (hr : r.ready (c.val x z) δ) (hc : holds (rk w c r) x z) :
    w.R.val x z ≤ reserve ((c.val x z).eta δ)*w.H.val x z := by
  let A := Form.scalar 100*w.R-Form.scalar 13*w.H
  let B := Form.scalar 113*w.H
  have hp : 0 ≤ B.val x z := by
    simp only [B,Form.val_mul,Form.val_scalar,Int.cast_ofNat]
    positivity
  have key : A.val x z ≤ Closing.d*(c.val x z).eta δ*B.val x z := by
    cases r with
    | middle => exact Signs.rank_sound hp hW hr hc
    | high => exact Signs.rank_sound hp hW hr hc
    | low =>
      have hl : 0 < δ ∧ δ ≤ c.u.val x z := hr.1
      have hf : c.f.val x z = 0 := hr.2.1.1
      change holds [[Signs.D*c.a*B-A],[w.vals.W-c.u]] x z at hc
      simp [holds] at hc
      simp only [Rates.eta,Rates.val,hf,zero_mul,add_zero]
      rcases hc with ok|bad
      · exact ok.le
      · exact ((not_lt.mpr (hW.trans hl.2)) bad).elim
  simp only [A,B,Form.val_mul,Form.val_sub,Form.val_scalar,Int.cast_ofNat] at key
  rw [show Closing.d = d by rfl] at key
  unfold reserve
  linarith only [key]

private lemma centered {e η w y r s : ℝ} (he : 0 < 1-e^2/2)
    (h : (r*(1-e^2/2)+e*s)^2 ≤
      reserve η*((r*(1-e^2/2)+e*s)^2+(1-e^2/2)*(1-e^2/2)*w*y)) :
    (1-reserve η)*(r-center e*s)^2 ≤ reserve η*w*y := by
  have hf : (r-center e*s)*(1-e^2/2) = r*(1-e^2/2)+e*s := by
    unfold Legendre.center
    have hpos : 0 < 2-e^2 := by linarith only [he]
    field_simp
    ring
  apply le_of_mul_le_mul_right _ (pow_pos he 2)
  rw [mul_assoc,← mul_pow,hf]
  linarith only [h]

variable {r : Region} {c : Rates Form} {t e δ : ℝ}

lemma Verified.rank (v : Verified r c) 
    (h : Chosen r c (ez e) δ) (he : e ∈ Icc (-E) E) (ht : t ∈ Icc a b)
    (hw : (raw.truncate l).ddY e t ≤ δ) :
    let η := (c.val 0 (ez e)).eta δ
    (1-reserve η)*((raw.truncate l).dB e t-center e*(raw.truncate l).dY e t)^2 ≤
      reserve η*(raw.truncate l).ddY e t*(raw.truncate l).J t := by
  let m := raw.truncate l
  have hp : 0 < m.J t := charge_pos ht
  have hW : 0 < m.ddY e t := W_positive e he t ht
  have hb := base_pos he
  dsimp only
  rcases le_or_gt t l with hu|hu
  · let x := pc t
    let z := ez e
    have h₁ : (active t).J.val x z = m.J t := left_J t e hu
    have h₂ : (active t).Y''.val x z = m.ddY e t :=
      congrArg Values.W (left_val t e hu)
    have h₃ : (active t).R.val x z = (m.dB e t * (1-e^2/2) + e*m.dY e t)^2 := by
      simp only [Inputs.R,Form.val_mul,Form.val_add,z,x,base_val,ev_val,left_dB t e hu,
        left_dY t e hu,pow_two,m]
    have h₄ : (active t).H.val x z =
        (active t).R.val x z + (1-e^2/2)*(1-e^2/2)*m.ddY e t*m.J t := by
      have hb₀ : base.val x z = 1-e^2/2 := base_val _ _
      rw [Inputs.H,Form.val_add,Form.val_mul,Form.val_mul,Form.val_mul,hb₀,h₁,h₂]
    have h₀ : 0 ≤ (active t).H.val x z := by
      rw [h₄,h₃]
      exact add_nonneg (sq_nonneg _) (mul_nonneg (mul_nonneg
        (mul_nonneg hb.le hb.le) hW.le) hp.le)
    have hc := (v.both he ⟨ht.1,hu⟩).2
    have h₅ : (active t).vals.W.val x z ≤ δ := h₂.le.trans hw
    have h₆ := reserve_rank h₀ h₅ (h.on x) hc
    rw [h.uniform,h₄,h₃] at h₆
    exact centered hb h₆
  · have hid : (raw.truncate l).dB e t-center e*(raw.truncate l).dY e t = 0 := by
      simp only [Legendre.Base.dB,Legendre.Base.dY,Legendre.Base.truncate,cutoff,if_neg (not_le.mpr hu),Legendre.center,
        sub_zero,zero_sub,mul_zero,add_zero]
      have hpos : 0 < 2-e^2 := by linarith only [hb]
      field_simp
      ring
    rw [hid,zero_pow (by decide : 2 ≠ 0),mul_zero]
    have hres : 0 ≤ reserve ((c.val 0 (ez e)).eta δ) := by
      unfold reserve
      have hη := h.ready.2.2.1
      exact add_nonneg (by norm_num) (mul_nonneg (mul_nonneg (by norm_num) Signs.d_pos.le) hη)
    exact mul_nonneg (mul_nonneg hres hW.le) hp.le

end Spencer.Offset.P19
