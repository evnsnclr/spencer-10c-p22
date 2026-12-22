import Spencer.Empirical.A269673Start
import Spencer.Offset.P19Data
import Spencer.Global.BivarFast
import Spencer.Global.BivarTaylor

/-! # Exact transition certificates

Substitute z=lo*x²/L(lo) in the time-zero slice of h and
substitute (newT±x−a)/(b−a) in the polynomial p. The two difference
polynomials share one strictly positive scaling factor. Their domains
meet at b−newT, where the increasing argument reaches the join of the
polynomial with the exponential continuation. -/
namespace Spencer.Empirical.A269673.P22
def newT : ℝ := 5.474994588
def newβ : ℝ := 0.0000120008
open Spencer.Offset
open Spencer.Global.Bivar
open Spencer.Offset.P19 (a b pc PD pDen)

def switchH : U := compose [0,0,896736295000] 15025585380903 (hnum.headD [])
def switchHD : ℤ := 100000000000000 * 15025585380903^13
def switchP (s : ℤ) : U := compose [1052498647,250000000*s] 1058750000 P19.pnum
def switchPD : ℤ := pDen * 1058750000^32
def switchTop : U := uadd [1153023528111 * switchHD] (uscale 96057458750000000 switchH)
def switchScale : ℤ := 96078888750000000 * switchHD
def switchDelta (q : U) : U :=
  usub (uscale switchPD switchTop) (uscale switchScale (uadd (switchP (-1)) q))

def joinValue : U := [48415959680 * 1058750000^32]

set_option Elab.async false

set_option maxHeartbeats 60000000 in
theorem switch_check_1 : ucheck 0 6251353 250000000 (switchDelta (switchP 1)) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_2 : ucheck 500108240000 20842040752947 20000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_3 : ucheck 41684081505894 62026014018841 40000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_4 : ucheck 62026014018841 82367946531788 40000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_5 : ucheck 164735893063576 185077825576523 80000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_6 : ucheck 740311302306092 760653234819039 320000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_7 : ucheck 1521306469638078 1541648402151025 640000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_8 : ucheck 3083296804302050 3103638736814997 1280000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_9 : ucheck 3103638736814997 3123980669327944 1280000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_10 : ucheck 390497583665993 410839516178940 160000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_11 : ucheck 102709879044735 123051811557682 40000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_12 : ucheck 492207246230728 512549178743675 160000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_13 : ucheck 4100393429949400 4120735362462347 1280000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_14 : ucheck 4120735362462347 4141077294975294 1280000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_15 : ucheck 2070538647487647 2090880580000594 640000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_16 : ucheck 1045440290000297 1065782222513244 320000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_17 : ucheck 266445555628311 286787488141258 80000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_18 : ucheck 573574976282516 593916908795463 160000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_19 : ucheck 593916908795463 614258841308410 160000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

set_option maxHeartbeats 60000000 in
theorem switch_check_20 : ucheck 307129420654205 327471353167152 80000000000000 (switchDelta joinValue) = true := by
  rw [← fast_eq]
  decide +kernel

end Spencer.Empirical.A269673.P22
