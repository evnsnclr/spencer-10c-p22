import Spencer.Global.Rounding
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Scalar data for harmonic rounding

The function ρ is the coordinate resource divided by the available total.
The selector T may have either sign. The variables r and η respectively
control the lower bound on the absolute row coefficient and the weight
of the nonconstant Fourier term.
-/
noncomputable section
open Set Real
namespace Spencer.Harmonic

structure Rule where
  A : ℝ
  μ : ℝ
  α : ℝ
  s : ℝ
  t₀ : ℝ
  V : ℝ → ℝ
  ell : ℝ → ℝ
  ρ : ℝ → ℝ
  Q : ℝ → ℝ

def z (x : ℝ) := 1 - x

def G (r a b : ℝ) := √((a+b)^2 - 4*a*b*r^2)

def mix (η ρ r a b : ℝ) :=
  (1-η)*(a+b)^(1/ρ) + η*(G r a b)^(1/ρ)

def CosineBound (K L η : ℝ) : Prop :=
  ∀ w : ℝ, 0 < w → exp (-K*w-L*w^2) ≤ 1-η+η*cos (π*w/2)

namespace Rule
open Global.Round (dist)
variable (P : Rule)

def lam := P.A * P.α^2
def nu := P.μ * P.α
def f (d : ℝ) := P.lam*d^2 + P.nu*d

def p (x : ℝ) := z x * P.ell x
def q (x : ℝ) := 1 - P.p x
def mean (x : ℝ) := z x * (1 + 2*x*P.ell x)
def variance (x : ℝ) := 4*x^2*P.p x*P.q x
def cost (x : ℝ) :=
  P.p x*log (P.ell x / P.V x) + P.q x*log (P.q x) +
  P.lam * ((P.mean x)^2 / P.ρ x + P.variance x) + P.nu*P.mean x

def wt (x : ℝ) (b : Bool) := if b then 1 else z x * P.V x
def mass {n : ℕ} (x : Fin n → ℝ) (ε : Fin n → Bool) :=
  exp (-P.f (dist x ε)) * ∏ j, P.wt (x j) (ε j)

def K (T t : ℝ) := P.α*(2*P.A*t+P.μ) - T
def H (T t : ℝ) := P.A*t^2 + P.μ*t - P.Q t - log P.s - T*t/P.α

def plus (T t x c : ℝ) :=
  exp (-T*z x - P.K T t*(1-c)*z x - P.lam*(1-c)^2*(z x)^2)
def minus (T t x c : ℝ) :=
  z x*P.V x * exp (-T*(1+x) - P.K T t*(1+c)*(1+x) - P.lam*(1+c)^2*(1+x)^2)

def Check (T t η h x c r : ℝ) : Prop :=
  mix η (P.ρ x) r (P.plus T t x c) (P.minus T t x c) ≤
    exp (h - P.cost x / P.ρ x)

end Rule

structure Scalar (P : Rule) : Prop where
  A_pos : 0 < P.A
  α_pos : 0 < P.α
  s_pos : 0 < P.s
  t₀_pos : 0 < P.t₀
  V_pos : ∀ x ∈ Icc (0:ℝ) 1, 0 < P.V x
  ell_pos : ∀ x ∈ Icc (0:ℝ) 1, 0 < P.ell x
  q_pos : ∀ x ∈ Icc (0:ℝ) 1, 0 < P.q x
  ρ_pos : ∀ x ∈ Ico (0:ℝ) 1, 0 < P.ρ x
  ρ_one : P.ρ 1 = 0
  choose : ∀ t : ℝ, P.t₀ ≤ t → ∃ T η : ℝ,
    η ∈ Icc (0:ℝ) (1/2) ∧ -P.A*P.t₀^2 ≤ P.H T t ∧
    CosineBound (P.K T t) P.lam η ∧
    ∀ x ∈ Ico (0:ℝ) 1, ∀ c : ℝ, |c| ≤ 1 →
      ∃ r ∈ Icc (0:ℝ) |c|, P.Check T t η (P.H T t) x c r

end Spencer.Harmonic
