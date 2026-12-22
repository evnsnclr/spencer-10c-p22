import Spencer.Harmonic.Chunks

/-! # The 256 numerical cosine tests -/
namespace Spencer.Harmonic.S1130

def step (z a : I) (j : ℕ) := 1 - (z*a).byNat j
def sine (t : I) :=
  let z := t*t
  t * step z (step z (step z (step z (step z (step z 1 156) 110) 72) 42) 20) 6

noncomputable def stepR (z a : ℝ) (j : ℕ) := 1-z*a/j

theorem step_sound {Z A : I} {z a : ℝ} (hz : Z.Sound z) (ha : A.Sound a) (j : ℕ) :
    (step Z A j).Sound (stepR z a j) := I.s1.sub ((hz.mul ha).byNat j)

theorem sine_sound {T : I} {t : ℝ} (ht : T.Sound t) :
    (sine T).Sound (sin13 t) := by
  have hz := ht.mul ht
  have s := ht.mul (step_sound hz (step_sound hz (step_sound hz (step_sound hz
    (step_sound hz (step_sound hz I.s1 156) 110) 72) 42) 20) 6)
  simpa only [stepR,Nat.cast_ofNat,mul_one,pow_two,sin13,sine] using s

def cap (i : ℕ) : I :=
  let y := I.rat (11*((i:ℤ)+1)) (14*128)
  if 1100*(i+1) ≤ 157*1792 then 2*(sine y*sine y) else 2

theorem cap_sound (i : ℕ) : (cap i).Sound (cosCap i) := by
  have h : (I.rat (11*((i:ℤ)+1)) (14*128)).Sound ((11:ℝ)*(i+1)/(14*128)) := by
    simpa only [Int.cast_ofNat,Int.cast_natCast,Int.cast_add,Int.cast_mul,Int.cast_one]
      using I.sound_rat (11*((i:ℤ)+1)) (14*128)

  have test : (11:ℝ)*(i+1)/(14*128) ≤ 1.57 ↔ 1100*(i+1) ≤ 157*1792 := by
    have h1 : (11:ℝ)*(i+1)/(14*128) ≤ 1.57 ↔ (1100:ℝ)*(i+1) ≤ 157*1792 :=
      ⟨fun a => by linarith,fun a => by linarith⟩
    rw [h1]
    norm_cast
  simp only [cap,cosCap,test,pow_two]
  split
  · exact I.s2.mul ((sine_sound h).mul (sine_sound h))
  · exact I.s2

namespace Node
variable (n : Node)
def single (i : ℕ) : Bool :=
  let w := I.rat i 128
  (n.ηi * cap i).le (1-I.decay (n.Ki*w+lamI*(w*w)))

def sharp : Bool := (List.range 256).all fun i => n.single (i+1)

theorem sharp_sound {γ : ℝ} (hg : Range γ) (h : n.sharp = true) :
    Sharp ((rule γ).K n.T n.t) (rule γ).lam n.η := by
  intro i lo hi
  have k : n.single i = true := by
    have e := List.all_eq_true.mp h (i-1) (List.mem_range.mpr (by omega))
    simpa [Nat.sub_add_cancel lo] using e
  have hw : (I.rat i 128).Sound ((i:ℝ)/128) := by simpa using I.sound_rat i 128
  simp only [pow_two]
  exact (n.ηs.mul (cap_sound i)).le
    (I.s1.sub (((n.Ks hg).mul hw).add (hg.lam.mul (hw.mul hw))).decay) k

end Node
end Spencer.Harmonic.S1130

