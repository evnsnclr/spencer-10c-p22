import Spencer.Empirical.A269673Start
import Spencer.Offset.P19Data
import Spencer.Global.BivarFast
import Spencer.Global.BivarTaylor

/-! # Exact transition certificates

Substitute z=lo*x²/L(lo) in the time-zero slice of h and
substitute (T±x−a)/(b−a) in the polynomial p. The two difference
polynomials share one strictly positive scaling factor. Their domains
meet at b−T, where the increasing argument reaches the join of the
polynomial with the exponential continuation. -/
namespace Spencer.Empirical.A269673
open Spencer.Offset
open Spencer.Global.Bivar
open Spencer.Offset.P19 (a b pc PD pDen)

def switchH : U := compose [0,0,896736295000] 15025585380903 (hnum.headD [])
def switchHD : ℤ := 100000000000000 * 15025585380903^13
def switchP (s : ℤ) : U := compose [21050394678271,5000000000000*s] 21175000000000 P19.pnum
def switchPD : ℤ := pDen * 21175000000000^32
def switchTop : U := uadd [64516228454037633 * switchHD] (uscale 3841956456710000000000 switchH)
def switchScale : ℤ := 3843155550000000000000 * switchHD
def switchDelta (q : U) : U :=
  usub (uscale switchPD switchTop) (uscale switchScale (uadd (switchP (-1)) q))

def joinValue : U := [48415959680 * 21175000000000^32]

set_option Elab.async false

set_option maxHeartbeats 60000000 in
theorem switch_check_1 : ucheck 0 124605321729 5000000000000 (switchDelta (switchP 1)) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_2 : ucheck 124605321729 10295782447338 5000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_3 : ucheck 20591564894676 30762742020285 10000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_4 : ucheck 61525484040570 71696661166179 20000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_5 : ucheck 143393322332358 153564499457967 40000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_6 : ucheck 153564499457967 163735676583576 40000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

end Spencer.Empirical.A269673
