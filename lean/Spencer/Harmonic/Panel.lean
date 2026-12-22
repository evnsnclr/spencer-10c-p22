import Spencer.Harmonic.Scale
import Spencer.Harmonic.Cosine

/-!
# Obtaining the continuous harmonic selector on a quadratic panel

The affine selector charges a quadratic correction on each interval. Its
positive part times a quarter of the squared interval length suffices at
both endpoints. The cosine majorant uses the smaller of the two endpoint
decay rates.
-/
noncomputable section
open Real Set
namespace Spencer.Harmonic

theorem CosineBound.mono {K K' L η : ℝ} (h : CosineBound K L η) (hk : K ≤ K') :
    CosineBound K' L η := by
  intro w hw
  exact (exp_le_exp.mpr (sub_le_sub_right
    (mul_le_mul_of_nonneg_right (neg_le_neg hk) hw.le) _)).trans (h w hw)

namespace Rule

def Selected (P : Rule) (t : ℝ) : Prop :=
  ∃ T η : ℝ, η ∈ Icc (0:ℝ) (1/2) ∧ -P.A*P.t₀^2 ≤ P.H T t ∧
    CosineBound (P.K T t) P.lam η ∧
    ∀ x ∈ Ico (0:ℝ) 1, ∀ c : ℝ, |c| ≤ 1 →
      ∃ r ∈ Icc (0:ℝ) |c|, P.Check T t η (P.H T t) x c r

variable {P : Rule} {B : Strips}
variable {a b d t T₀ t₀ T₁ t₁ η h₀ h₁ u v : ℝ}

lemma scalar_of (h : Regular P) (sel : ∀ t, P.t₀ ≤ t → P.Selected t) : Scalar P :=
  ⟨h.A_pos,h.α_pos,h.s_pos,h.t₀_pos,h.V_pos,h.ell_pos,h.q_pos,
    fun x hx => (h.resource x hx).1,h.ρ_one,sel⟩

lemma loss_nonneg (P : Rule) (a T₀ t₀ T₁ t₁ : ℝ) :
    0 ≤ P.loss a T₀ t₀ T₁ t₁ :=
  div_nonneg (mul_nonneg (le_max_left _ _) (sq_nonneg _)) (by norm_num)

private lemma product_loss (P : Rule) (a T₀ t₀ T₁ t₁ : ℝ)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v=1) :
    u*v*((P.A-a-(T₁-T₀)/(t₁-t₀)/P.α)*(t₁-t₀)^2) ≤ P.loss a T₀ t₀ T₁ t₁ := by
  have hp : u*v ≤ 1/4 := by
    have hs2 : (u+v)^2 = 1 := by rw [hs]; norm_num
    nlinarith only [hs2,sq_nonneg (u-v)]
  let D := P.A-a-(T₁-T₀)/(t₁-t₀)/P.α
  refine (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_right (le_max_right 0 D) (sq_nonneg (t₁-t₀)))
    (mul_nonneg hu hv)).trans ?_
  unfold loss
  change u*v*(max 0 D * (t₁-t₀)^2) ≤ max 0 D * (t₁-t₀)^2/4
  linarith only [mul_le_mul_of_nonneg_right hp
    (mul_nonneg (le_max_left 0 D) (sq_nonneg (t₁-t₀)))]

private lemma margin_identity (hα : 0 < P.α) (hlt : t₀ < t₁)
    (hQ : ∀ t ∈ Icc t₀ t₁, P.Q t = a*t^2+b*t+d)
    (ht : u*t₀+v*t₁ ∈ Icc t₀ t₁) (hs : u+v=1) :
    u*P.H T₀ t₀ + v*P.H T₁ t₁ - P.H (u*T₀+v*T₁) (u*t₀+v*t₁) =
      u*v*((P.A-a-(T₁-T₀)/(t₁-t₀)/P.α)*(t₁-t₀)^2) := by
  have he : (P.A-a-(T₁-T₀)/(t₁-t₀)/P.α)*(t₁-t₀)^2 =
      (P.A-a)*(t₁-t₀)^2 - (T₁-T₀)*(t₁-t₀)/P.α := by
    have := (sub_pos.mpr hlt).ne'
    field_simp
  unfold H
  rw [hQ t₀ ⟨le_rfl,hlt.le⟩, hQ t₁ ⟨hlt.le,le_rfl⟩, hQ _ ht, he,
    show v = 1-u by linarith only [hs]]
  ring

lemma Panel.interp_bound (panel : P.Panel B a T₀ t₀ T₁ t₁ η h₀ h₁)
    (hα : 0 < P.α) (hQ : ∀ t ∈ Icc t₀ t₁, P.Q t = a*t^2+b*t+d)
    (ht : u*t₀+v*t₁ ∈ Icc t₀ t₁) (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v=1) :
    u*h₀+v*h₁ ≤ P.H (u*T₀+v*T₁) (u*t₀+v*t₁) := by
  have he := margin_identity (T₀ := T₀) (T₁ := T₁) hα panel.lt hQ ht hs
  have hl := he.le.trans (product_loss P a T₀ t₀ T₁ t₁ hu hv hs)
  linarith only [hl, mul_le_mul_of_nonneg_left panel.left_bound hu,
    mul_le_mul_of_nonneg_left panel.right_bound hv,
    congrArg (fun z => z*P.loss a T₀ t₀ T₁ t₁) hs]

lemma Panel.cosine (panel : P.Panel B a T₀ t₀ T₁ t₁ η h₀ h₁)
    (h : Regular P) (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v=1) :
    CosineBound (P.K (u*T₀+v*T₁) (u*t₀+v*t₁)) P.lam η := by
  rw [P.K_affine _ _ _ _ hs]
  rcases le_total (P.K T₀ t₀) (P.K T₁ t₁) with he | he
  · refine (panel.left.sharp.cosine panel.left.K_lower (lam_regular h).le panel.eta).mono ?_
    linarith only [mul_le_mul_of_nonneg_left he hv, congrArg (fun z => z*P.K T₀ t₀) hs]
  · refine (panel.right.sharp.cosine panel.right.K_lower (lam_regular h).le panel.eta).mono ?_
    linarith only [mul_le_mul_of_nonneg_left he hu, congrArg (fun z => z*P.K T₁ t₁) hs]

/-- Each finite panel supplies an admissible selector at every intermediate
margin, on a common covering family of strips. -/
theorem Panel.select (panel : P.Panel B a T₀ t₀ T₁ t₁ η h₀ h₁)
    (h : Regular P) (cover : Cover B)
    (hQ : ∀ t ∈ Icc t₀ t₁, P.Q t = a*t^2+b*t+d)
    (ht : t ∈ Icc t₀ t₁) : P.Selected t := by
  obtain ⟨u,v,hu,hv,hs,he⟩ := interpolate ht
  rw [he] at ht ⊢
  have hH := panel.interp_bound h.α_pos hQ ht hu hv hs
  refine ⟨u*T₀+v*T₁,η,panel.eta,le_trans ?_ hH,panel.cosine h hu hv hs,?_⟩
  · linarith only [mul_le_mul_of_nonneg_left panel.left.h_lower hu,
      mul_le_mul_of_nonneg_left panel.right.h_lower hv,
      congrArg (fun z => z*(-P.A*P.t₀^2)) hs]
  intro x hx c hc
  obtain ⟨⟨r,R⟩,hm,hrc,hr,hR⟩ := cover |c| ⟨abs_nonneg _,hc⟩
  have hrr : r ∈ Icc (0:ℝ) 1 := ⟨hr,hrc.1.trans hc⟩
  have h0 := EndCheck.check h panel.left panel.eta hx hrc hr hR hm
  have h1 := EndCheck.check h panel.right panel.eta hx hrc hr hR hm
  exact ⟨r,⟨hr,hrc.1⟩,(Check.interpolate h hx hrr panel.eta hu hv hs h0 h1).relax hH⟩

end Rule
end Spencer.Harmonic
