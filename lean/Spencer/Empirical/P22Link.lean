import Spencer.Empirical.A269673Smooth
import Spencer.Empirical.A269673Shape
import Spencer.Offset.Positive
import Spencer.Harmonic.GridProof
import Spencer.Empirical.P22Switch
import Spencer.Empirical.WideDescent
import Spencer.Global.R295.Coord
import Spencer.Offset.P19Assemble
import Spencer.Offset.Finish
import Spencer.Constant

/-! Conditional integration of the empirical P21 profile.
Use the R295 profile overlay from the 2.698642 build.
The terminal tensor and harmonic hypotheses remain to be discharged. -/
noncomputable section
namespace Spencer.Empirical.A269673.P22
open Global.R295
open Spencer.Offset

abbrev Terminal := Offset.Compact P19.raw P19.a P19.b P19.l P19.k P19.E
abbrev Rounding := Harmonic.Scalar (Harmonic.S1130.rule Round.gamma)

theorem shifted_eq {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (u x : Fin n → ℝ) :
    Offset.shifted Round.gamma A u x = Global.R295.shifted A u x := by
  funext i
  simp only [Offset.shifted, Global.R295.shifted, row, mul_sub, Finset.sum_sub_distrib]

variable (rank : Wide.Rank lo (59/200) σ σp h hz hzz g gz gzz j jz jzz p pz pzz)
    (prices : Wide.Prices lo (59/200) L Lp h hv hz hzz g gv gz gzz j jv jz jzz p pv pz pzz)
include rank prices

theorem square_of_terminal (cert : Terminal) (hs : Rounding) (n : ℕ) :
    Linear.Bound n n ((269668845/100000000)*Real.sqrt n) := by
  have ht : newT ≤ P19.b := by norm_num [newT,P19.b]
  have ha : cert.barrier.a ≤ newT-H := by
    change P19.a ≤ newT-H
    norm_num [P19.a,newT,H]
  refine Offset.square_of_early cert.barrier polyProfile Round.gamma
    (C := 269668845/100000000) (v := lo) (T := newT) (H := H) (β := newβ) (L := L lo)
    (b := P19.b) (h := h lo)
    (by norm_num [Round.gamma]) polyProfile.curv hs
    (by norm_num) (by norm_num) (by norm_num [lo]) (by norm_num [newβ,lo])
    (by norm_num [newT,lo,Round.gamma]) ht ha (by norm_num [H])
    (by rw [start_eq]; norm_num) (by rw [start_eq]; norm_num [lo,H])
    (shape.h_zero lo ⟨le_rfl,(shift_of_rank rank).range.le⟩) ?_ ?_ n
  · intro x hx
    have agree (t : ℝ) (hb : t ≤ P19.b) : cert.barrier.p t = P19.p t :=
      P19.raw.extend_p hb
    rw [agree _ ((sub_le_self newT hx.1).trans ht), agree _ (min_le_left _ _)]
    exact switch_strict x hx
  · intro k hk A hA u hu hv'
    simp only [shifted_eq]
    exact Wide.descend smooth_h smooth_g smooth_j smooth_p shape (shift_of_rank rank)
      rank prices curv_continuous polyProfile A hA u hu hk hv'

theorem global_of_terminal (cert : Terminal) (hs : Rounding) :
    5 / Real.sqrt 8 ≤ Problem10c.C ∧ Problem10c.C ≤ 269668845/100000000 :=
  ⟨Problem10c.hamming_lower Problem10c.least.1, Problem10c.least.2 fun n A ha =>
    Linear.zero_target (square_of_terminal rank prices cert hs n) A ha⟩


theorem reduce_to_checks (hp : Offset.priceBounds (P19.raw.truncate P19.l) P19.a P19.b P19.k P19.E)
    (grid : Harmonic.S1130.GridProof) : Problem10c.C ≤ 269668845/100000000 :=
  (global_of_terminal rank prices (P19.compact_of P19.S_positive P19.W_positive hp)
    (Harmonic.S1130.scalar_of_grid (by norm_num [Harmonic.S1130.Range, Set.mem_Icc, Round.gamma]) grid)).2
#print axioms reduce_to_checks
end Spencer.Empirical.A269673.P22
