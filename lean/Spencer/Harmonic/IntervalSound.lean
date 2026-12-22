import Spencer.Harmonic.Interval

/-! # Soundness of the scalar interval operations -/
namespace Spencer.Harmonic.I
open Set
theorem S_pos : (0:ℝ) < S := by norm_num [S]

private theorem floor_le {a b : ℤ} {x : ℝ} (hb : 0 < (b:ℝ)) (ha : (a:ℝ) ≤ x*b) :
    ((a / b : ℤ) : ℝ) ≤ x := by
  have h : 0 < b := by exact_mod_cast hb
  apply le_of_mul_le_mul_right _ hb
  exact le_trans (by exact_mod_cast Int.ediv_mul_le a h.ne') ha

private theorem le_ceil {a b : ℤ} {x : ℝ} (hb : 0 < (b:ℝ)) (ha : x*b ≤ (a:ℝ)) :
    x ≤ ((-(-a / b) : ℤ) : ℝ) := by
  have t : ((-a / b : ℤ) : ℝ) ≤ -x := floor_le hb (by push_cast; linarith)
  rw [Int.cast_neg]
  linarith

variable {a b : I} {x y : ℝ}

theorem Sound.le (ha : a.Sound x) (hb : b.Sound y) (hc : a.le b = true) : x ≤ y := by
  simp only [I.le,Bool.and_eq_true,decide_eq_true_eq] at hc
  obtain ⟨⟨p,q⟩,e⟩ := hc
  apply le_of_mul_le_mul_right _ S_pos
  exact (ha p).2.trans ((Int.cast_le.mpr e).trans (hb q).1)

theorem Sound.positive (ha : a.Sound x) (h : a.positive = true) : 0 < x := by
  simp only [I.positive,Bool.and_eq_true,decide_eq_true_eq] at h
  exact pos_of_mul_pos_left ((Int.cast_pos.mpr h.2).trans_le (ha h.1).1) S_pos.le


theorem sound_exact (z : ℤ) : (exact z).Sound (z:ℝ) := by
  intro _
  simp [exact]

theorem sound_nat (n : ℕ) : (OfNat.ofNat n : I).Sound (n:ℝ) := by
  change (exact (n : ℤ)).Sound _
  simpa only [Int.cast_natCast] using sound_exact (n:ℤ)

theorem s0 : Sound 0 0 := by simpa using sound_nat 0
theorem s1 : Sound 1 1 := by simpa using sound_nat 1
theorem s2 : Sound 2 2 := by simpa using sound_nat 2
theorem s4 : Sound 4 4 := by simpa using sound_nat 4
theorem s6 : Sound 6 6 := by simpa using sound_nat 6

theorem sound_rat (z d : ℤ) : (rat z d).Sound ((z:ℝ)/d) := by
  simp only [Sound,rat,decide_eq_true_eq]
  intro hd
  have h : (0:ℝ) < d := by exact_mod_cast hd
  constructor
  · apply floor_le h
    push_cast
    field_simp
    all_goals exact le_rfl
  · rw [neg_mul]
    apply le_ceil h
    push_cast
    field_simp
    all_goals exact le_rfl

theorem Sound.add (ha : a.Sound x) (hb : b.Sound y) : (a+b).Sound (x+y) := by
  change Sound (I.add a b) _
  simp only [Sound,I.add,Bool.and_eq_true,Int.cast_add,add_mul]
  rintro ⟨p,q⟩
  exact ⟨add_le_add (ha p).1 (hb q).1,add_le_add (ha p).2 (hb q).2⟩


theorem Sound.neg (ha : a.Sound x) : (-a).Sound (-x) := by
  change Sound (I.neg a) _
  simp only [Sound,I.neg,Int.cast_neg,neg_mul,neg_le_neg_iff]
  exact fun p => (ha p).symm

theorem Sound.sub (ha : a.Sound x) (hb : b.Sound y) : (a-b).Sound (x-y) := by
  change Sound (I.sub a b) _
  simp only [Sound,I.sub,Bool.and_eq_true,Int.cast_sub,sub_mul]
  rintro ⟨p,q⟩
  exact ⟨sub_le_sub (ha p).1 (hb q).2,sub_le_sub (ha p).2 (hb q).1⟩

theorem Sound.byNat (ha : a.Sound x) (n : ℕ) : (a.byNat n).Sound (x/n) := by
  simp only [Sound,I.byNat,Bool.and_eq_true,decide_eq_true_eq]
  rintro ⟨p,q⟩
  have h : (0:ℝ) < (n:ℤ) := by exact_mod_cast q
  have ht : x / (n:ℝ) * S * (n:ℤ) = x*S := by
    push_cast
    field_simp
  exact ⟨floor_le h ((ha p).1.trans_eq ht.symm),le_ceil h (ht.trans_le (ha p).2)⟩


private theorem corners {l h u v X Y : ℝ} (hx : l ≤ X ∧ X ≤ h) (hy : u ≤ Y ∧ Y ≤ v) :
    min (min (l*u) (l*v)) (min (h*u) (h*v)) ≤ X*Y ∧
    X*Y ≤ max (max (l*u) (l*v)) (max (h*u) (h*v)) := by
  have f (a : ℝ) : min (a*u) (a*v) ≤ a*Y ∧ a*Y ≤ max (a*u) (a*v) := by
    rcases le_total 0 a with ha|ha
    · exact ⟨min_le_of_left_le (mul_le_mul_of_nonneg_left hy.1 ha),
        le_max_of_le_right (mul_le_mul_of_nonneg_left hy.2 ha)⟩
    · exact ⟨min_le_of_right_le (mul_le_mul_of_nonpos_left hy.2 ha),
        le_max_of_le_left (mul_le_mul_of_nonpos_left hy.1 ha)⟩
  rcases le_total 0 Y with hY|hY
  · exact ⟨min_le_of_left_le ((f l).1.trans (mul_le_mul_of_nonneg_right hx.1 hY)),
      le_max_of_le_right ((mul_le_mul_of_nonneg_right hx.2 hY).trans (f h).2)⟩
  · exact ⟨min_le_of_right_le ((f h).1.trans (mul_le_mul_of_nonpos_right hx.2 hY)),
      le_max_of_le_left ((mul_le_mul_of_nonpos_right hx.1 hY).trans (f l).2)⟩


theorem Sound.mul (ha : a.Sound x) (hb : b.Sound y) : (a*b).Sound (x*y) := by
  change Sound (I.mul a b) _
  simp only [Sound,I.mul,Bool.and_eq_true]
  rintro ⟨p,q⟩
  have h := corners (ha p) (hb q)
  have he : x*y*S*S = x*S*(y*S) := by ring
  constructor
  · apply floor_le S_pos
    simp only [Int.cast_min,Int.cast_mul,he]
    exact h.1
  · apply le_ceil S_pos
    simp only [Int.cast_max,Int.cast_mul,he]
    exact h.2

private theorem quotient {d c : ℤ} (hd : 0 < (d:ℝ)) (hc : 0 < (c:ℝ))
    (hx : (a.lo:ℝ) ≤ x*S ∧ x*S ≤ (a.hi:ℝ)) (hy : 0 < y)
    (hl : (a.lo:ℝ)*(y*S) ≤ (a.lo:ℝ)*d)
    (hh : (a.hi:ℝ)*c ≤ (a.hi:ℝ)*(y*S)) :
    ((a.lo*S/d:ℤ):ℝ) ≤ x/y*S ∧ x/y*S ≤ ((-(-a.hi*S/c):ℤ):ℝ) := by
  constructor
  · apply floor_le hd
    push_cast
    apply le_of_mul_le_mul_right _ hy
    calc
      _ = (a.lo:ℝ)*(y*S) := by ring
      _ ≤ (a.lo:ℝ)*d := hl
      _ ≤ (x*S)*d := mul_le_mul_of_nonneg_right hx.1 hd.le
      _ = x/y*S*d*y := by field_simp
  · rw [neg_mul]
    apply le_ceil hc
    push_cast
    apply le_of_mul_le_mul_right _ hy
    calc
      _ = x*S*c := by field_simp
      _ ≤ (a.hi:ℝ)*c := mul_le_mul_of_nonneg_right hx.2 hc.le
      _ ≤ (a.hi:ℝ)*(y*S) := hh
      _ = a.hi*S*y := by ring


theorem Sound.div (ha : a.Sound x) (hb : b.Sound y) : (a/b).Sound (x/y) := by
  change Sound (I.div a b) _
  simp only [Sound,I.div,Bool.and_eq_true,decide_eq_true_eq]
  rintro ⟨⟨p,q⟩,t⟩
  have h := hb q
  have hp : (0:ℝ) < b.lo := Int.cast_pos.mpr t
  have hq := hp.trans_le (h.1.trans h.2)
  have hy := pos_of_mul_pos_left (hp.trans_le h.1) S_pos.le
  refine quotient (a := a) ?_ ?_ (ha p) hy ?_ ?_
  · split <;> assumption
  · split <;> assumption
  · split
    next hneg => exact mul_le_mul_of_nonpos_left h.1 (Int.cast_nonpos.mpr hneg.le)
    next hn => exact mul_le_mul_of_nonneg_left h.2 (by exact_mod_cast (not_lt.mp hn))
  · split
    next hneg => exact mul_le_mul_of_nonpos_left h.2 (Int.cast_nonpos.mpr hneg.le)
    next hn => exact mul_le_mul_of_nonneg_left h.1 (by exact_mod_cast (not_lt.mp hn))

end Spencer.Harmonic.I

