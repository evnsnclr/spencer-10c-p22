import Spencer.Offset.P19Checks
import Spencer.Offset.P19Deriv

/-! # Positivity on the indicated subintervals -/
namespace Spencer.Offset.P19
open Global.Bivar Set

lemma positive_cert (t : ℝ) (ht : t ∈ Icc a b) :
    0 < ueval pnum (pc t) := by
  by_cases h0 : pc t ≤ 1/2
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ positive_check0
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢
    constructor <;> linarith
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ positive_check1
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢
  constructor <;> linarith

lemma negative_cert (t : ℝ) (ht : t ∈ Icc a b) :
    0 < ueval (uscale (-1) (ud pnum)) (pc t) := by
  by_cases h0 : pc t ≤ 1/2
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ negative_check0
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢
    constructor <;> linarith
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ negative_check1
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢
  constructor <;> linarith

lemma stop_cert (t : ℝ) (ht : t ∈ Icc a 1.42) :
    0 < ueval stopNum (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ stop_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma chargeLeft_cert (t : ℝ) (ht : t ∈ Icc a c) :
    0 < ueval (charge jnumLeft) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ chargeLeft_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma lowerLeft_cert (t : ℝ) (ht : t ∈ Icc a c) :
    0 < ueval (lower hnumLeft jnumLeft) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ lowerLeft_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma upperLeft_cert (t : ℝ) (ht : t ∈ Icc a c) :
    0 < ueval (upper hnumLeft jnumLeft) (pc t) := by
  by_cases h0 : pc t ≤ 1/22
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ upperLeft_check0
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢
    constructor <;> linarith
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ upperLeft_check1
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢
  constructor <;> linarith

lemma marginLeft_cert (t : ℝ) (ht : t ∈ Icc a c) :
    0 < ueval (margin unumLeft jnumLeft) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ marginLeft_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma dualLeft_cert (t : ℝ) (ht : t ∈ Icc a c) :
    0 < ueval (gap unumLeft hnumLeft jnumLeft) (pc t) := by
  by_cases h0 : pc t ≤ 1/44
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualLeft_check0
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢
    constructor <;> linarith
  by_cases h1 : pc t ≤ 3/88
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualLeft_check1
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 h1 ⊢
    constructor <;> linarith
  by_cases h2 : pc t ≤ 4/88
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualLeft_check2
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 h1 h2 ⊢
    constructor <;> linarith
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualLeft_check3
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 h1 h2 ⊢
  constructor <;> linarith

lemma chargeBoth_cert (t : ℝ) (ht : t ∈ Icc c m) :
    0 < ueval (charge jnumBoth) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ chargeBoth_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma lowerBoth_cert (t : ℝ) (ht : t ∈ Icc c m) :
    0 < ueval (lower hnumBoth jnumBoth) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ lowerBoth_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma upperBoth_cert (t : ℝ) (ht : t ∈ Icc c m) :
    0 < ueval (upper hnumBoth jnumBoth) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ upperBoth_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma marginBoth_cert (t : ℝ) (ht : t ∈ Icc c m) :
    0 < ueval (margin unumBoth jnumBoth) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ marginBoth_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma dualBoth_cert (t : ℝ) (ht : t ∈ Icc c m) :
    0 < ueval (gap unumBoth hnumBoth jnumBoth) (pc t) := by
  by_cases h0 : pc t ≤ 227/1694
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualBoth_check0
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢
    constructor <;> linarith
  by_cases h1 : pc t ≤ 300/1694
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualBoth_check1
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 h1 ⊢
    constructor <;> linarith
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualBoth_check2
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 h1 ⊢
  constructor <;> linarith

lemma chargeOuter_cert (t : ℝ) (ht : t ∈ Icc m l) :
    0 < ueval (charge jnumOuter) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ chargeOuter_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma lowerOuter_cert (t : ℝ) (ht : t ∈ Icc m l) :
    0 < ueval (lower hnumOuter jnumOuter) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ lowerOuter_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma upperOuter_cert (t : ℝ) (ht : t ∈ Icc m l) :
    0 < ueval (upper hnumOuter jnumOuter) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ upperOuter_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma marginOuter_cert (t : ℝ) (ht : t ∈ Icc m l) :
    0 < ueval (margin unumOuter jnumOuter) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ marginOuter_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma dualOuter_cert (t : ℝ) (ht : t ∈ Icc m l) :
    0 < ueval residual (pc t) := by
  by_cases h0 : pc t ≤ 304/847
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualOuter_check0
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢
    constructor <;> linarith
  by_cases h1 : pc t ≤ 689/1694
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualOuter_check1
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 h1 ⊢
    constructor <;> linarith
  by_cases h2 : pc t ≤ 1459/3388
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualOuter_check2
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 h1 h2 ⊢
    constructor <;> linarith
  by_cases h3 : pc t ≤ 1540/3388
  · apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualOuter_check3
    norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 h1 h2 h3 ⊢
    constructor <;> linarith
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ dualOuter_check4
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 h1 h2 h3 ⊢
  constructor <;> linarith

lemma majorLeft_cert (t : ℝ) (ht : t ∈ Icc 1.42 c) :
    0 < ueval (majorNum (minor unumLeft) uDen) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ majorLeft_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma majorBoth_cert (t : ℝ) (ht : t ∈ Icc c m) :
    0 < ueval (majorNum (minor unumBoth) uDen) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ majorBoth_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma majorOuter_cert (t : ℝ) (ht : t ∈ Icc m l) :
    0 < ueval (majorNum (minor unumOuter) uDen) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ majorOuter_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

lemma majorRight_cert (t : ℝ) (ht : t ∈ Icc l b) :
    0 < ueval (majorNum pnum pDen) (pc t) := by
  apply fast_pos _ _ _ _ _ (by decide) (by decide) _ majorRight_check0
  norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢
  constructor <;> linarith

end Spencer.Offset.P19
