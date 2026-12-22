import Spencer.Harmonic.PanelData
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-! # Outward rounded scalar intervals

The validity flag remembers division by an interval meeting the nonpositive
axis. All operations propagate earlier failures. The last comparison must
check the flag even when the computed integer endpoints are favorable.
-/
namespace Spencer.Harmonic

structure I where
  lo : ℤ
  hi : ℤ
  ok : Bool := true

namespace I
def S : ℤ := 1000000000000000000
def exact (v : ℤ) : I := ⟨v*S,v*S,true⟩
def rat (v d : ℤ) : I := ⟨v*S/d,-(-v*S/d),decide (0 < d)⟩
def add (a b : I) : I := ⟨a.lo+b.lo,a.hi+b.hi,a.ok && b.ok⟩
def sub (a b : I) : I := ⟨a.lo-b.hi,a.hi-b.lo,a.ok && b.ok⟩
def neg (a : I) : I := ⟨-a.hi,-a.lo,a.ok⟩

def mul (a b : I) : I :=
  let z := a.lo*b.lo
  let x := a.lo*b.hi
  let y := a.hi*b.lo
  let w := a.hi*b.hi
  ⟨(min (min z x) (min y w))/S,-(-(max (max z x) (max y w))/S),a.ok && b.ok⟩
def div (a b : I) : I :=
  ⟨a.lo*S/(if a.lo < 0 then b.lo else b.hi),
   -(-a.hi*S/(if a.hi < 0 then b.hi else b.lo)),a.ok && b.ok && decide (0 < b.lo)⟩
def byNat (a : I) (b : ℕ) : I :=
  ⟨a.lo/b,-(-a.hi/b),a.ok && decide (0 < b)⟩

instance : Add I := ⟨add⟩
instance : Sub I := ⟨sub⟩
instance : Mul I := ⟨mul⟩
instance : Div I := ⟨div⟩
instance : Neg I := ⟨neg⟩
instance (n : ℕ) : OfNat I n := ⟨exact n⟩

def le (a b : I) : Bool := a.ok && b.ok && decide (a.hi ≤ b.lo)
def positive (a : I) : Bool := a.ok && decide (0 < a.lo)
def Sound (a : I) (x : ℝ) : Prop :=
  a.ok = true → (a.lo:ℝ) ≤ x*S ∧ x*S ≤ (a.hi:ℝ)


