import Spencer.Harmonic.Interval

/-! # Rational expressions used in the one-coordinate tests -/
namespace Spencer.Harmonic.I

def horner (x : I) (j : ℕ) : ℕ → I
  | 0 => 1
  | k+1 => 1 - (x * (horner x (j+1) k)).byNat j

def twice : ℕ → I → I → I × I
  | 0, h, e => (h,e)
  | k+1, h, e => twice k ((h * (1+e)).byNat 2) (e*e)

def expPair (x : I) : I × I :=
  let w := x.byNat 32
  let err : I := ⟨-150000,150000,x.ok && decide (-32*S ≤ x.lo) && decide (x.hi ≤ 32*S)⟩
  let h := horner w 2 14 + err
  twice 5 h (1-w*h)

def decay (x : I) := (expPair x).2

def arc (t : I) (j : ℕ) : ℕ → I
  | 0 => 0
  | k+1 => (1:I).byNat (2*j+1) + t * arc t (j+1) k

def logUnit (t : I) (n : ℕ) := arc (t*t) 0 n

def cubic (D : I) := 1+D*(1+D.byNat 2+(D*D).byNat 6)
def bonus (η D : I) := η * (1-1/cubic D)

def excess (m w₀ z : I) :=
  let w := w₀*z
  w₀*(6+w)/(m*(6+4*w))


def upperCost (m l p q V L ν x : I) : I :=
  let d := 1+2*x*l
  let v := (V-l)/(V+l)
  let e := p/(1+q)
  let b := -2*q*logUnit e 9/(1+q)
  (l*(b-2*v*logUnit v 20)+L*(d*d/m+4*x*x*l*q)+ν*d)/m

def expr (m V L T K η c r x : I) :=
  let z := 1-x
  let A := T+K*(1-c)+L*(1-c)*(1-c)*z
  let B := (T+K*(1+c)+L*(1+c)*(1+c)*(1+x))*(1+x)
  let b := V * decay B
  let a := expPair (A*z)
  let w := b - A*a.1
  let F := 1+z*w
  let g := 2*a.2*b*r*r/(F*F)
  let D := g/m*(1+g*z)
  let y := bonus η D
  excess m w z - y - (y*y).byNat 2

end Spencer.Harmonic.I

