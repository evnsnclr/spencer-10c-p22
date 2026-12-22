import Spencer.Offset.P19Data
import Spencer.Closing.Signs
import Spencer.Global.BivarOps

/-! # Integer polynomial expressions for the signed margins -/
namespace Spencer.Offset.P19
open Spencer.Closing
open Global.Bivar Check Signs

def pen : ℕ := 10000000000000000
def uen : ℕ := 237392651959957695567282563037883948740757463138865900762701479458751690000000000000000000000000000000000000000000000

def curve (p : U) (den : ℕ) (h : 0 < den) : Form :=
  Form.input (liftX p) den h

def ev : Form := Form.input [[-17,34]] 200 (by decide)
def half : Form := Form.input [[1]] 2 (by decide)
def base : Form := one-ev*ev*half
def tv : Form := curve [253,847] 200 (by decide)

def p₀ : Form := curve pnum pen (by decide)
def p₁ : Form := curve (uscale 200 (ud pnum)) (pen*847) (by decide)
def p₂ : Form := curve (uscale 40000 (ud (ud pnum))) (pen*847^2) (by decide)
def u₀ (unum : U) : Form := curve unum uen (by decide)
def u₁ (unum : U) : Form := curve (uscale 200 (ud unum)) (uen*847) (by decide)
def u₂ (unum : U) : Form := curve (uscale 40000 (ud (ud unum))) (uen*847^2) (by decide)

def h₀ (hnum : U) : Form := curve hnum uen (by decide)
def h₁ (hnum : U) : Form := curve (uscale 200 (ud hnum)) (uen*847) (by decide)
def h₂ (hnum : U) : Form := curve (uscale 40000 (ud (ud hnum))) (uen*847^2) (by decide)

def j₀ (jnum : U) : Form := curve jnum uen (by decide)
def j₁ (jnum : U) : Form := curve (uscale 200 (ud jnum)) (uen*847) (by decide)
def j₂ (jnum : U) : Form := curve (uscale 40000 (ud (ud jnum))) (uen*847^2) (by decide)

structure Inputs where
  t : Form
  p : Form
  p' : Form
  p'' : Form
  u : Form
  u' : Form
  u'' : Form
  h : Form
  h' : Form
  h'' : Form
  j : Form
  j' : Form
  j'' : Form

def left (un hn jn : U) : Inputs := ⟨tv,p₀,p₁,p₂,u₀ un,u₁ un,u₂ un,h₀ hn,h₁ hn,h₂ hn,j₀ jn,j₁ jn,j₂ jn⟩

noncomputable def active (t : ℝ) := left (unum t) (hnum t) (jnum t)
def first := left unumLeft hnumLeft jnumLeft
def second := left unumBoth hnumBoth jnumBoth
def third := left unumOuter hnumOuter jnumOuter
namespace Inputs
variable (p : Inputs)
def J := p.p+p.j
def Y := p.p-p.u+ev*p.h-ev*ev*p.J*half
def Y' := p.p'-p.u'+ev*p.h'-ev*ev*(p.p'+p.j')*half
def Y'' := p.p''-p.u''+ev*p.h''-ev*ev*(p.p''+p.j'')*half
def B := p.h-p.J*ev
def B' := p.h'-(p.p'+p.j')*ev
def vals : Values Form := ⟨p.Y,-p.t*p.Y'-two*p.Y,p.Y'',p.B⟩
def R := (p.B'*base+ev*p.Y')*(p.B'*base+ev*p.Y')
def H := p.R+base*base*p.Y''*p.J
end Inputs

def right : Values Form :=
  ⟨p₀*base,(-tv*p₁-two*p₀)*base,p₂*base,-p₀*ev⟩

def drop (p : U) : U := [p.headD 0]
def fixed : Inputs :=
  ⟨curve [253] 200 (by decide),
   curve (drop pnum) pen (by decide),
   curve (drop (uscale 200 (ud pnum))) (pen*847) (by decide),one,
   curve (drop unumLeft) uen (by decide),
   curve (drop (uscale 200 (ud unumLeft))) (uen*847) (by decide),one,
   curve (drop hnumLeft) uen (by decide),
   curve (drop (uscale 200 (ud hnumLeft))) (uen*847) (by decide),one,
   curve (drop jnumLeft) uen (by decide),
   curve (drop (uscale 200 (ud jnumLeft))) (uen*847) (by decide),one⟩

def kb : Form := Form.input [[(432544 * 55 - 2000000)]] 1000000 (by decide)
def kk : Form := Form.input [[432544^2]] 10000000000 (by decide)
def tail : Values Form := ⟨base,kb*base,kk*base,-ev⟩

def firstRect : Rect := ⟨0,77,847,0,1,1⟩
def secondRect : Rect := ⟨77,223,847,0,1,1⟩
def thirdRect : Rect := ⟨223,547,847,0,1,1⟩
def rightRect : Rect := ⟨547,847,847,0,1,1⟩
def unitRect : Rect := ⟨0,1,1,0,1,1⟩
def rk (w : Inputs) (c : Rates Form) (r : Region) : Claim :=
  let R := Form.scalar 100*w.R-Form.scalar 13*w.H
  let H := Form.scalar 113*w.H
  match r with
  | .low => [[Signs.D*c.a*H-R],[w.vals.W-c.u]]
  | .middle => Signs.rank w.vals.W R H c .middle
  | .high => Signs.rank w.vals.W R H c .high
end Spencer.Offset.P19
