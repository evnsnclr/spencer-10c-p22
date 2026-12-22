import Spencer.Harmonic.Expression
import Spencer.Harmonic.S1130Regular

/-! # Arithmetic for the first harmonic table
A node consists of a scaled margin, tilt, mixture weight and lowered
exponent. The rescaled coordinate parameter varies over a closed interval.
-/
open Set Real
namespace Spencer.Harmonic.S1130

def Range (γ : ℝ) := γ ∈ Icc (0.22176 : ℝ) 0.221779723
theorem Range.pos {γ : ℝ} (h : Range γ) : 0 < γ := (by norm_num : (0:ℝ) < 0.22176).trans_le h.1

def αI : I := ⟨543764500000000000,543789000000000000,true⟩
def lamI : I := ⟨81903360000000000,81910644361333334,true⟩
def νI := I.rat 702 1000 * αI

variable {γ : ℝ}

theorem Range.alpha (h : Range γ) : αI.Sound (rule γ).α := by
  have hp : 0 ≤ γ/0.75 := div_nonneg h.pos.le (by norm_num)
  have hl : 0.5437645 ≤ √(γ/0.75) := by
    rw [Real.le_sqrt (by norm_num) hp]
    rw [le_div_iff₀ (by norm_num : (0:ℝ) < 0.75)]
    exact le_trans (by norm_num) h.1
  have hu : √(γ/0.75) ≤ 0.543789 := by
    rw [Real.sqrt_le_iff]
    refine ⟨by norm_num,(div_le_iff₀ (by norm_num : (0:ℝ) < 0.75)).mpr ?_⟩
    exact h.2.trans (by norm_num)
  intro _
  change (_:ℝ) ≤ √(γ/0.75)*I.S ∧ √(γ/0.75)*I.S ≤ _
  simp only [αI,I.S,Int.cast_ofNat]
  constructor <;> linarith


theorem Range.lam (h : Range γ) : lamI.Sound (rule γ).lam := by
  have hp : 0 ≤ γ/0.75 := div_nonneg h.pos.le (by norm_num)
  have he := Real.sq_sqrt hp
  intro _
  change (_:ℝ) ≤ 0.277*(√(γ/0.75))^2*I.S ∧ 0.277*(√(γ/0.75))^2*I.S ≤ _
  rw [he]
  norm_num [lamI,I.S]
  constructor <;> linarith [h.1,h.2]

theorem Range.nu (h : Range γ) : νI.Sound (rule γ).nu := by
  have e : (I.rat 702 1000).Sound 0.702 := by
    convert I.sound_rat 702 1000 using 1
    norm_num
  exact e.mul h.alpha

def A : I := I.rat 277 1000
def mu : I := I.rat 702 1000

theorem sound_A (γ : ℝ) : A.Sound (rule γ).A := by
  change (I.rat 277 1000).Sound 0.277
  convert I.sound_rat 277 1000 using 1
  norm_num

theorem sound_mu (γ : ℝ) : mu.Sound (rule γ).μ := by
  change (I.rat 702 1000).Sound 0.702
  convert I.sound_rat 702 1000 using 1
  norm_num

def m (x : I) := (1+x)*(I.rat 295 1000-I.rat 197 10000*x*x)/I.rat 188 100
def ell (x : I) := I.rat 1 2 + x*(I.rat (-356) 1000+x*(I.rat (-79) 1000+x*I.rat 105 1000))
def V (x : I) := 1+x*(I.rat 607 1000+x*(I.rat 643 1000+x*I.rat 1 1000))


noncomputable def resource (x : ℝ) :=
  (1+x)*((0.295:ℝ)-0.0197*x*x)/(1.13+0.75)

variable {x : ℝ} {X : I}

theorem sound_m (hx : X.Sound x) : (m X).Sound (resource x) := by
  have a : (I.rat 295 1000).Sound 0.295 := by
    convert I.sound_rat 295 1000 using 1
    norm_num
  have b : (I.rat 197 10000).Sound 0.0197 := by
    convert I.sound_rat 197 10000 using 1
    norm_num
  have c : (I.rat 188 100).Sound (1.13+0.75) := by
    convert I.sound_rat 188 100 using 1
    norm_num
  exact ((I.s1.add hx).mul (a.sub ((b.mul hx).mul hx))).div c

theorem sound_V (γ : ℝ) (hx : X.Sound x) : (V X).Sound ((rule γ).V x) := by
  have a : (I.rat 607 1000).Sound 0.607 := by
    convert I.sound_rat 607 1000 using 1
    norm_num
  have b : (I.rat 643 1000).Sound 0.643 := by
    convert I.sound_rat 643 1000 using 1
    norm_num
  have c : (I.rat 1 1000).Sound 0.001 := by
    convert I.sound_rat 1 1000 using 1
    norm_num
  exact I.s1.add (hx.mul (a.add (hx.mul (b.add (hx.mul c)))))


theorem sound_ell (γ : ℝ) (hx : X.Sound x) : (ell X).Sound ((rule γ).ell x) := by
  have a : (I.rat (-356) 1000).Sound (-0.356) := by
    convert I.sound_rat (-356) 1000 using 1
    norm_num
  have b : (I.rat (-79) 1000).Sound (-0.079) := by
    convert I.sound_rat (-79) 1000 using 1
    norm_num
  have c : (I.rat 105 1000).Sound 0.105 := by
    convert I.sound_rat 105 1000 using 1
    norm_num
  have d : (I.rat 1 2).Sound 0.5 := by
    convert I.sound_rat 1 2 using 1
    norm_num
  exact d.add (hx.mul (a.add (hx.mul (b.add (hx.mul c)))))


structure Node where
  margin : ℤ
  tilt : ℤ
  weight : ℤ
  lower : ℤ
  deriving Repr
namespace Node
variable (n : Node)
noncomputable def t := (n.margin:ℝ)/1000
noncomputable def T := (n.tilt:ℝ)/10000
noncomputable def η := (n.weight:ℝ)/1000
noncomputable def H := (n.lower:ℝ)/I.S
def ti := I.rat n.margin 1000
def Ti := I.rat n.tilt 10000
def ηi := I.rat n.weight 1000
def Hi : I := ⟨n.lower,n.lower,true⟩
def Ki := αI*(2*A*n.ti+mu)-n.Ti

theorem ts : n.ti.Sound n.t := by
  simpa [t,ti] using I.sound_rat n.margin 1000
theorem Ts : n.Ti.Sound n.T := by
  simpa [T,Ti] using I.sound_rat n.tilt 10000
theorem ηs : n.ηi.Sound n.η := by
  simpa [η,ηi] using I.sound_rat n.weight 1000
theorem Hs : n.Hi.Sound n.H := by
  intro _
  simp [Hi,H,div_mul_cancel₀ _ I.S_pos.ne']

theorem Ks (h : Range γ) : n.Ki.Sound ((rule γ).K n.T n.t) :=
  (h.alpha.mul (((I.s2.mul (sound_A γ)).mul n.ts).add (sound_mu γ))).sub n.Ts


def leaf (c r : ℤ) (x : I) : Bool :=
  let p := (1-x)*ell x
  let cost := I.upperCost (m x) (ell x) p (1-p) (V x) lamI νI x
  let extra := I.expr (m x) (V x) lamI n.Ti n.Ki n.ηi (I.rat c 1000) (I.rat r 1000) x
  (cost+extra).le n.Hi

theorem leaf_sound {c r : ℤ} (h : Range γ) (hr : (r:ℝ)/1000 ∈ Icc (0:ℝ) 1)
    (he : 0 ≤ n.η) (hx : x ∈ Ico (0:ℝ) 1) (hv : X.Sound x)
    (hl : n.leaf c r X = true) :
    (rule γ).Check n.T n.t n.η n.H x ((c:ℝ)/1000) ((r:ℝ)/1000) := by
  have reg := regular γ h.pos
  have h₁ : x ∈ Icc (0:ℝ) 1 := ⟨hx.1,hx.2.le⟩
  have hm : 0 < resource x :=
    pos_of_mul_pos_right (show 0 < (1-x)*resource x from (reg.resource x hx).1)
      (sub_nonneg.mpr hx.2.le)
  have hp : ((1-X)*ell X).Sound ((rule γ).p x) := (I.s1.sub hv).mul (sound_ell γ hv)
  have hc : (I.rat c 1000).Sound ((c:ℝ)/1000) := by simpa using I.sound_rat c 1000
  have hs : (I.rat r 1000).Sound ((r:ℝ)/1000) := by simpa using I.sound_rat r 1000

  refine ScalarTest.check hx.2 hm rfl hr he (reg.ell_pos x h₁) (reg.q_pos x h₁)
    (ell_le_V γ h₁) ?_
  have hcost := I.sound_cost (sound_m hv) (sound_ell γ hv) hp (I.s1.sub hp)
    (sound_V γ hv) h.lam h.nu hv
  have hbonus := I.sound_expr (sound_m hv) (sound_V γ hv) h.lam n.Ts (n.Ks h) n.ηs hc hs hv
  exact (hcost.add hbonus).le n.Hs hl

end Node
end Spencer.Harmonic.S1130

