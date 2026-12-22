import Spencer.Legendre.Data
import Spencer.Harmonic.S1130

/-!
# A terminal barrier with additional resource offset

The conventional resource X−1 used during the early motion is replaced by
X−1.13 on the last part of the descent. This buys an additional rank
allowance while preserving the Legendre objective and its derivatives.
-/
noncomputable section
open Set
namespace Spencer.Offset
open Legendre (Base d center)
open Harmonic.S1130 (Q)

def reserve (η : ℝ) : ℝ := 1.13 - 1 + 1.13*d*η

def priced (m : Base) (a e δ η μ t : ℝ) : Prop :=
  m.T a e δ t ≤ (1-η)*m.S e t + (1+d*η)*δ*m.Y e t + μ*m.B e t ∧
  (m.ddY e t ≤ δ →
    (1-reserve η)*(m.dB e t-center e*m.dY e t)^2 ≤ reserve η*m.ddY e t*m.J t)

def priceBounds (m : Base) (a b k E : ℝ) : Prop :=
  ∀ e ∈ Icc (-E) E, ∀ δ : ℝ, 0 < δ → ∃ η ∈ Icc (0:ℝ) 1, ∃ μ : ℝ,
    k^2*(1-e^2/2) ≤ (1-η)*(k*b-2)*(1-e^2/2) + (1+d*η)*δ*(1-e^2/2) - μ*e ∧
    ∀ t ∈ Icc a b, priced m a e δ η μ t

structure Barrier extends Base where
  a : ℝ
  E : ℝ
  a_pos : 0 < a
  E_pos : 0 < E
  E_small : E < 1/2
  p_pos : ∀ t, a ≤ t → 0 < p t
  p_anti : AntitoneOn p (Ici a)
  p_cont : Continuous p
  u_cont : Continuous u
  h_cont : Continuous h
  j_cont : Continuous j
  J_pos : ∀ t, a ≤ t → 0 < toBase.J t
  h_bound : ∀ t, a ≤ t → |h t| ≤ toBase.J t * E
  dual : ∀ t, a ≤ t → h t ^ 2 ≤ 2 * u t * toBase.J t
  Y_pos : ∀ e ∈ Icc (-E) E, ∀ t, a ≤ t → 0 < toBase.Y e t
  major : ∀ t, 1.42 ≤ t → Real.exp (-Q t) ≤ toBase.Y 0 t
  stop : ∀ t ∈ Icc a 1.42, 0.75 ≤ toBase.Y 0 t
  S_pos : ∀ e ∈ Icc (-E) E, ∀ t, a ≤ t → 0 < toBase.S e t
  W_pos : ∀ e ∈ Icc (-E) E, ∀ t, a ≤ t → 0 < toBase.ddY e t
  prices : ∀ e ∈ Icc (-E) E, ∀ δ : ℝ, 0 < δ →
    ∃ η ∈ Icc (0:ℝ) 1, ∃ μ : ℝ, ∀ t, a ≤ t → priced toBase a e δ η μ t
  support : toBase.supports

end Spencer.Offset
