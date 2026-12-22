import Spencer.Harmonic.Tail

/-!
# Joining certified intervals
The right-hand endpoint of the last panel also controls the entire tail.
-/
noncomputable section
open Set
namespace Spencer.Harmonic.Rule

variable {P : Rule} {B : Strips}
variable {x y z a b d k T₀ t₀ T₁ t₁ η h₀ h₁ : ℝ}

def OnRange (P : Rule) (x y : ℝ) := ∀ t ∈ Icc x y, P.Selected t

lemma OnRange.append (l : P.OnRange x y) (r : P.OnRange y z) :
    P.OnRange x z := by
  intro t ht
  rcases le_total t y with h | h
  · exact l t ⟨ht.1,h⟩
  · exact r t ⟨h,ht.2⟩

lemma Panel.onRange (panel : P.Panel B a T₀ t₀ T₁ t₁ η h₀ h₁)
    (h : Regular P) (cover : Cover B)
    (hQ : ∀ t ∈ Icc t₀ t₁, P.Q t = a*t^2+b*t+d) : P.OnRange t₀ t₁ :=
  fun _ ht => panel.select h cover hQ ht

theorem Panel.scalar (last : P.Panel B a T₀ t₀ T₁ t₁ η h₀ h₁)
    (h : Regular P) (cover : Cover B) (checked : P.OnRange P.t₀ t₁)
    (hk : k ≤ 2*P.A*t₁+P.μ-T₁/P.α)
    (hQ : ∀ t, t₁ ≤ t → P.Q t = P.Q t₁+k*(t-t₁)) :
    Scalar P := by
  apply scalar_of h
  intro t ht
  rcases le_total t t₁ with l | r
  · exact checked t ⟨ht,l⟩
  · exact last.tail h cover hk (hQ t r) r

end Spencer.Harmonic.Rule
