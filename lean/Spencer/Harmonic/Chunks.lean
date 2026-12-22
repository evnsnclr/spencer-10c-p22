import Spencer.Harmonic.Nodes

/-! # Exhaustive closed-interval checks on a dyadic grid -/
open Set Real
namespace Spencer.Harmonic.S1130.Node
variable {n : Node} {c r : ℤ} {a b d : ℕ}

def unit (j : ℕ) : ℤ := j*61035156250000

def cell (a b : ℕ) : I := ⟨unit a,unit b,true⟩

def run (n : Node) (c r : ℤ) (b : ℕ) : ℕ → List ℕ → Bool
  | a, [] => n.leaf c r (cell a b)
  | a, d::rest => n.leaf c r (cell a d) && run n c r b d rest

def Held (n : Node) (c r : ℤ) (a b : ℕ) : Prop :=
  ∀ γ : ℝ, Range γ → (r:ℝ)/1000 ∈ Icc (0:ℝ) 1 →
    0 ≤ n.η → ∀ x ∈ Ico (0:ℝ) 1, x*I.S ∈ Icc (unit a:ℝ) (unit b:ℝ) →
    (rule γ).Check n.T n.t n.η n.H x ((c:ℝ)/1000) ((r:ℝ)/1000)

theorem Held.append (l : n.Held c r a d) (u : n.Held c r d b) : n.Held c r a b := by
  intro γ h hr he x hx hd
  rcases le_total (x*I.S) (↑(unit d) : ℝ) with ht|ht
  · exact l γ h hr he x hx ⟨hd.1,ht⟩
  · exact u γ h hr he x hx ⟨ht,hd.2⟩

theorem held_of_leaf (test : n.leaf c r (cell a b) = true) : n.Held c r a b :=
  fun _ h hr he _ hx hv => n.leaf_sound (X:=cell a b) h hr he hx (fun _ => hv) test


theorem held_of_run (rest : List ℕ) (test : n.run c r b a rest = true) : n.Held c r a b := by
  induction rest generalizing a with
  | nil => exact held_of_leaf test
  | cons d rest ih =>
    rw [run,Bool.and_eq_true] at test
    exact (held_of_leaf test.1).append (ih test.2)

theorem Held.finish (h : n.Held c r 0 16384) {γ : ℝ}
    (hg : Range γ) (hr : (r:ℝ)/1000 ∈ Icc (0:ℝ) 1) (he : 0 ≤ n.η)
    (x : ℝ) (hx : x ∈ Ico (0:ℝ) 1) :
    (rule γ).Check n.T n.t n.η n.H x ((c:ℝ)/1000) ((r:ℝ)/1000) := by
  apply h γ hg hr he x hx
  rw [mem_Icc]
  norm_num [unit,I.S]
  constructor <;> linarith [hx.1,hx.2]

end Spencer.Harmonic.S1130.Node

