import Spencer.Harmonic.Mixture
import Spencer.Harmonic.PanelData
import Spencer.Global.TiltExcludedKernel

/-!
# Reducing all row coefficients to strip endpoints

On either sign of a strip, the same lower cutoff for the absolute
coefficient is admissible throughout. Each weight is convex for the
specified curvature condition. This allows interpolation through the
two-atom mixture, even if the selector T is negative.
-/
noncomputable section
open Real Set
namespace Spencer.Harmonic

structure Regular (P : Rule) : Prop where
  A_pos : 0 < P.A
  α_pos : 0 < P.α
  s_pos : 0 < P.s
  t₀_pos : 0 < P.t₀
  V_pos : ∀ x ∈ Icc (0:ℝ) 1, 0 < P.V x
  ell_pos : ∀ x ∈ Icc (0:ℝ) 1, 0 < P.ell x
  q_pos : ∀ x ∈ Icc (0:ℝ) 1, 0 < P.q x
  resource : ∀ x ∈ Ico (0:ℝ) 1, P.ρ x ∈ Ioc (0:ℝ) 1
  ρ_one : P.ρ 1 = 0

lemma interpolate {a b c : ℝ} (h : c ∈ Icc a b) :
    ∃ u v : ℝ, 0 ≤ u ∧ 0 ≤ v ∧ u+v=1 ∧ c=u*a+v*b := by
  rcases (h.1.trans h.2).eq_or_lt with he|he
  · exact ⟨1,0,zero_le_one,le_rfl,by norm_num,by linarith only [he,h.1,h.2]⟩
  have hd := sub_pos.mpr he
  refine ⟨(b-c)/(b-a),(c-a)/(b-a),
    div_nonneg (sub_nonneg.mpr h.2) hd.le,div_nonneg (sub_nonneg.mpr h.1) hd.le,?_,?_⟩
  all_goals field_simp; ring

lemma mix_interp {η ρ r a b c d e f M u v : ℝ} (hρ : ρ ∈ Ioc (0:ℝ) 1)
    (hη : η ∈ Icc (0:ℝ) (1/2)) (hr : r ∈ Icc (0:ℝ) 1)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (he : 0 ≤ e) (hf : 0 ≤ f)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v=1)
    (hle : e ≤ u*a+v*c) (hlf : f ≤ u*b+v*d)
    (h1 : mix η ρ r a b ≤ M) (h2 : mix η ρ r c d ≤ M) :
    mix η ρ r e f ≤ M := by
  refine (mix_mono hρ hη hr he hf hle hlf).trans <|
    (mix_convex hρ hη hr ha hb hc hd hu hv hs).trans ?_
  linarith only [mul_le_mul_of_nonneg_left h1 hu, mul_le_mul_of_nonneg_left h2 hv,
    congrArg (fun z => z*M) hs]

namespace Rule
open Global.Tilt (kernel kernel_convex)
variable {P : Rule} (h : Regular P)
variable {T t x η a b c r d H u v : ℝ}

include h in
lemma lam_regular : 0 < P.lam :=
  mul_pos h.A_pos (pow_pos h.α_pos 2)

lemma plus_positive (P : Rule) (T t x c : ℝ) : 0 < P.plus T t x c := exp_pos _

include h in
lemma minus_positive (T t c : ℝ) (hx : x ∈ Ico (0:ℝ) 1) : 0 < P.minus T t x c :=
  mul_pos (mul_pos (sub_pos.mpr hx.2) (h.V_pos x ⟨hx.1,hx.2.le⟩)) (exp_pos _)

private lemma plus_kernel (P : Rule) (T t x c : ℝ) :
    P.plus T t x c = exp (-T*z x)*kernel (P.K T t) P.lam ((1-c)*z x) := by
  rw [plus,kernel,← exp_add]
  congr 1
  ring

private lemma minus_kernel (P : Rule) (T t x c : ℝ) :
    P.minus T t x c = z x*P.V x*exp (-T*(1+x))*kernel (P.K T t) P.lam ((1+c)*(1+x)) := by
  rw [minus,kernel,mul_assoc (z x * P.V x),← exp_add]
  congr 2
  ring

include h in
lemma plus_convex (hk : 0 < P.K T t) (hk2 : 2*P.lam ≤ (P.K T t)^2)
    (hx : x ∈ Ico (0:ℝ) 1) (ha : |a| ≤ 1) (hb : |b| ≤ 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v=1) :
    P.plus T t x (u*a+v*b) ≤ u*P.plus T t x a + v*P.plus T t x b := by
  have hz : 0 ≤ z x := sub_nonneg.mpr hx.2.le
  have hk' := (kernel_convex hk (lam_regular h) hk2).2
    (mem_Ici.mpr (mul_nonneg (sub_nonneg.mpr (abs_le.mp ha).2) hz))
    (mem_Ici.mpr (mul_nonneg (sub_nonneg.mpr (abs_le.mp hb).2) hz)) hu hv hs
  simp only [smul_eq_mul] at hk'
  rw [show u*((1-a)*z x)+v*((1-b)*z x) = (1-(u*a+v*b))*z x by
    linear_combination z x*hs] at hk'
  simp only [plus_kernel]
  linarith only [mul_le_mul_of_nonneg_left hk' (exp_pos (-T*z x)).le]

include h in
lemma minus_convex (hk : 0 < P.K T t) (hk2 : 2*P.lam ≤ (P.K T t)^2)
    (hx : x ∈ Ico (0:ℝ) 1) (ha : |a| ≤ 1) (hb : |b| ≤ 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v=1) :
    P.minus T t x (u*a+v*b) ≤ u*P.minus T t x a + v*P.minus T t x b := by
  have hz : 0 ≤ 1+x := by linarith [hx.1]
  have hk' := (kernel_convex hk (lam_regular h) hk2).2
    (mem_Ici.mpr (mul_nonneg (show 0 ≤ 1+a by linarith [(abs_le.mp ha).1]) hz))
    (mem_Ici.mpr (mul_nonneg (show 0 ≤ 1+b by linarith [(abs_le.mp hb).1]) hz)) hu hv hs
  simp only [smul_eq_mul] at hk'
  rw [show u*((1+a)*(1+x))+v*((1+b)*(1+x)) = (1+(u*a+v*b))*(1+x) by
    linear_combination (1+x)*hs] at hk'
  simp only [minus_kernel]
  have hm : 0 ≤ z x*P.V x*exp (-T*(1+x)) :=
    mul_nonneg (mul_nonneg (sub_nonneg.mpr hx.2.le) (h.V_pos x ⟨hx.1,hx.2.le⟩).le)
      (exp_pos _).le
  linarith only [mul_le_mul_of_nonneg_left hk' hm]

include h in
lemma Check.on_segment (hk : 0 < P.K T t) (hk2 : 2*P.lam ≤ (P.K T t)^2)
    (hx : x ∈ Ico (0:ℝ) 1) (hη : η ∈ Icc (0:ℝ) (1/2))
    (hr : r ∈ Icc (0:ℝ) 1) (ha : |a| ≤ 1) (hb : |b| ≤ 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v=1)
    (h1 : P.Check T t η H x a r) (h2 : P.Check T t η H x b r) :
    P.Check T t η H x (u*a+v*b) r :=
  mix_interp (h.resource x hx) hη hr (P.plus_positive _ _ _ _).le
    (minus_positive h _ _ _ hx).le (P.plus_positive _ _ _ _).le
    (minus_positive h _ _ _ hx).le (P.plus_positive _ _ _ _).le
    (minus_positive h _ _ _ hx).le hu hv hs
    (plus_convex h hk hk2 hx ha hb hu hv hs)
    (minus_convex h hk hk2 hx ha hb hu hv hs) h1 h2

include h in
theorem Strip.check (Hstrip : P.Strip T t η H r d) (hk : 0 < P.K T t)
    (hk2 : 2*P.lam ≤ (P.K T t)^2) (hη : η ∈ Icc (0:ℝ) (1/2))
    (hx : x ∈ Ico (0:ℝ) 1) (hc : |c| ∈ Icc r d) (hr : 0 ≤ r) (hd : d ≤ 1) :
    P.Check T t η H x c r := by
  obtain ⟨hp,hp',hm,hm'⟩ := Hstrip x hx
  have hr1 := hc.1.trans (hc.2.trans hd)
  have hd0 := hr.trans (hc.1.trans hc.2)
  obtain ⟨u,v,hu,hv,hs,he⟩ := interpolate hc
  rcases le_total 0 c with hpos | hneg
  · rw [abs_of_nonneg hpos] at he
    rw [he]
    exact Check.on_segment h hk hk2 hx hη ⟨hr,hr1⟩
      (by rwa [abs_of_nonneg hr]) (by rwa [abs_of_nonneg hd0]) hu hv hs hp hp'
  · rw [abs_of_nonpos hneg] at he
    rw [show c = u*(-r)+v*(-d) by linarith only [he]]
    exact Check.on_segment h hk hk2 hx hη ⟨hr,hr1⟩
      (by rwa [abs_neg,abs_of_nonneg hr]) (by rwa [abs_neg,abs_of_nonneg hd0]) hu hv hs hm hm'

include h in
theorem EndCheck.check {B : Strips} (endpt : P.EndCheck B T t η H)
    (hη : η ∈ Icc (0:ℝ) (1/2)) (hx : x ∈ Ico (0:ℝ) 1) (hc : |c| ∈ Icc r d)
    (hr : 0 ≤ r) (hd : d ≤ 1) (hm : (r,d) ∈ B) :
    P.Check T t η H x c r :=
  Strip.check (r := r) (d := d) (c := c) h (endpt.strip (r,d) hm)
    ((by norm_num : (0:ℝ) < 1/3).trans_le endpt.K_lower) endpt.K_sq hη hx hc hr hd

end Rule
end Spencer.Harmonic
