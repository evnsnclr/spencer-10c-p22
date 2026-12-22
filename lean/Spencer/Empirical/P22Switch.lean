import Spencer.Empirical.P22SwitchCheck

/-! # The switch from the moving barrier to the terminal price polynomial -/
namespace Spencer.Empirical.A269673.P22
open Spencer.Offset
open Spencer.Global.Bivar
open Spencer.Offset.P19 (a b pc PD pDen)
open Set

theorem ucheck_interval (i j d : ℤ) (q : U) (hc : ucheck i j d q = true)
    (hd : 0 < (d : ℝ)) (hij : (i : ℝ) < j) (x : ℝ)
    (hlo : i ≤ d*x) (hhi : d*x ≤ j) : 0 < ueval q x := by
  let y := (d*x-i) / ((j : ℝ)-i)
  let z := (j-d*x) / ((j : ℝ)-i)
  have h : 0 < ((j : ℝ)-i) := sub_pos.mpr hij
  have hy : 0 ≤ y := div_nonneg (sub_nonneg.mpr hlo) h.le
  have hz : 0 ≤ z := div_nonneg (sub_nonneg.mpr hhi) h.le
  have he : y+z=1 := by unfold y z; field_simp; ring
  have hpos := ucheck_pos i j d q hc y z hy hz he hd
  have hxe : (i*z+j*y)/d = x := by unfold y z; field_simp; ring
  rwa [hxe] at hpos

theorem eval_switchH (x : ℝ) :
    ueval switchH x = switchHD * h lo (lo*x^2/L lo) := by
  have he : (hnum.headD []).length = 13 := by decide +kernel
  have hm : coord lo = 0 := by norm_num [coord]
  have harg : ueval [0,0,896736295000] x / ((15025585380903:ℤ):ℝ) =
      lo*x^2/L lo := by
    rw [start_eq]
    norm_num [ueval,lo]
    ring
  rw [switchH,eval_compose _ _ _ _ (by norm_num),he,harg,h,hm,eval_xzero]
  norm_num [switchHD,D]
  ring

theorem eval_switchP (s : ℤ) (x : ℝ) :
    ueval (switchP s) x = switchPD * P19.p (newT + s*x) := by
  have he : P19.pnum.length = 32 := by decide +kernel
  have harg : ueval [1052498647,250000000*s] x / ((1058750000:ℤ):ℝ) = pc (newT + s*x) := by
    norm_num [ueval,pc,newT,a,b]
    ring
  rw [switchP,eval_compose _ _ _ _ (by norm_num),he,harg,P19.p]
  norm_num [switchPD,pDen,PD]
  ring

theorem eval_joinValue (x : ℝ) :
    ueval joinValue x = switchPD * P19.p b := by
  have hn : P19.pnum.sum = 48415959680 := by decide +kernel
  have h : pc b = 1 := by norm_num [pc,a,b]
  rw [P19.p,h,ueval_one,hn]
  norm_num [ueval,joinValue,switchPD,pDen,PD]

theorem eval_switchTop (x : ℝ) :
    ueval switchTop x = switchScale *
      (newβ + (1 - newβ/lo) * h lo (lo*x^2/L lo)) := by
  rw [switchTop,ueval_add,ueval_scale,eval_switchH]
  norm_num [ueval,switchScale,newβ,lo]
  ring

theorem switch_delta_pos (x t : ℝ) (q : U)
    (he : ueval q x = switchPD * P19.p t) (hpos : 0 < ueval (switchDelta q) x) :
    P19.p (newT - x) + P19.p t < newβ + (1 - newβ/lo) * h lo (lo*x^2/L lo) := by
  have hm : newT + ((-1:ℤ):ℝ)*x = newT - x := by simp [sub_eq_add_neg]
  rw [switchDelta,ueval_sub,ueval_scale,ueval_scale,ueval_add,eval_switchTop,
    eval_switchP,hm,he] at hpos
  have hd : 0 < (switchScale:ℝ) * switchPD := by
    norm_num [switchScale,switchHD,switchPD,pDen]
  apply lt_of_mul_lt_mul_left _ hd.le
  linarith only [hpos]

/-- The strict inequality controls the two margin contributions at the switch.
The term with increasing argument is frozen at b once newT+x reaches b. -/
theorem switch_strict (x : ℝ) (hx : x ∈ Icc (0 : ℝ) H) :
    P19.p (newT - x) + P19.p (min b (newT+x)) <
      newβ + (1 - newβ/lo) * h lo (lo*x^2/L lo) := by
  have hx₀ := hx.1
  have hx₁ := hx.2
  by_cases he : newT+x ≤ b
  · rw [min_eq_right he]
    have hp : ueval (switchP 1) x = switchPD * P19.p (newT+x) := by
      simpa only [Int.cast_one,one_mul] using eval_switchP 1 x
    refine switch_delta_pos _ _ _ hp
      (ucheck_interval _ _ _ _ switch_check_1 (by norm_num) (by norm_num) x ?_ ?_)
    all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
  · rw [min_eq_left (le_of_not_ge he)]
    by_cases hs2 : x ≤ 20842040752947/20000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_2 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs3 : x ≤ 62026014018841/40000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_3 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs4 : x ≤ 20591986632947/10000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_4 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs5 : x ≤ 185077825576523/80000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_5 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs6 : x ≤ 760653234819039/320000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_6 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs7 : x ≤ 61665936086041/25600000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_7 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs8 : x ≤ 3103638736814997/1280000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_8 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs9 : x ≤ 390497583665993/160000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_9 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs10 : x ≤ 20541975808947/8000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_10 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs11 : x ≤ 61525905778841/20000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_11 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs12 : x ≤ 20501967149747/6400000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_12 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs13 : x ≤ 4120735362462347/1280000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_13 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs14 : x ≤ 2070538647487647/640000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_14 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs15 : x ≤ 1045440290000297/320000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_15 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs16 : x ≤ 266445555628311/80000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_16 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs17 : x ≤ 143393744070629/40000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_17 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs18 : x ≤ 593916908795463/160000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_18 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    by_cases hs19 : x ≤ 61425884130841/16000000000000
    · refine switch_delta_pos _ _ _ (eval_joinValue x)
        (ucheck_interval _ _ _ _ switch_check_19 (by norm_num) (by norm_num) x ?_ ?_)
      all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)
    refine switch_delta_pos _ _ _ (eval_joinValue x)
      (ucheck_interval _ _ _ _ switch_check_20 (by norm_num) (by norm_num) x ?_ ?_)
    all_goals (norm_num [newT,H,b] at he hx₀ hx₁ ⊢; linarith)

end Spencer.Empirical.A269673.P22
