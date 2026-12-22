import Spencer.Harmonic.SharpTest
import Spencer.Harmonic.Table
open Set
noncomputable section
namespace Spencer.Harmonic.S1130
def bands : Strips := [(0,0.55),(0.55,0.85),(0.85,0.95),(0.95,0.997),(0.997,1)]
theorem bands_cover : Cover bands := by
  intro y hy
  rcases hy with ⟨hl,hu⟩
  simp only [bands,List.mem_cons,List.not_mem_nil,or_false,exists_eq_or_imp,
    exists_eq_left,mem_Icc]
  norm_num
  by_cases a : y ≤ 11/20
  · left; exact ⟨hl,a⟩
  right
  by_cases b : y ≤ 17/20
  · left; exact ⟨le_of_not_ge a,b⟩
  right
  by_cases c : y ≤ 19/20
  · left; exact ⟨le_of_not_ge b,c⟩
  right
  by_cases d : y ≤ 997/1000
  · left; exact ⟨le_of_not_ge c,d⟩
  right; exact ⟨le_of_not_ge d,hu⟩

theorem log_floor : Real.log 0.75 ≤ -0.287682 := by
  have e := ScalarTest.log_ratio (a:=3) (b:=4) (by norm_num) (by norm_num) 4
  rw [show (0.75:ℝ) = 3/4 by norm_num]
  exact e.trans (by norm_num [ScalarTest.oddSum,ScalarTest.oddFrac])

variable {γ : ℝ}
theorem alpha_bounds (hg : Range γ) :
    (rule γ).α ∈ Icc (0.5437645:ℝ) 0.543789 := by
  have h := hg.alpha rfl
  norm_num [αI,I.S] at h
  constructor <;> linarith

theorem k_bounds (hg : Range γ) (T t : ℝ) (ht : 0 ≤ t)
    (hk : 0.406 ≤ 0.5437645*(2*0.277*t+0.702)-T) :
    1/3 ≤ (rule γ).K T t ∧ 2*(rule γ).lam ≤ ((rule γ).K T t)^2 := by
  have hm := mul_le_mul_of_nonneg_right (alpha_bounds hg).1
    (show 0 ≤ 2*0.277*t+0.702 by positivity)
  have hK : 0.406 ≤ (rule γ).K T t :=
    hk.trans (by change _ ≤ (rule γ).α*(2*0.277*t+0.702)-T; linarith only [hm])
  have hL := hg.lam rfl
  norm_num [lamI,I.S] at hL
  constructor
  · exact le_trans (by norm_num) hK
  · nlinarith only [hK,hL.2]

def margin (T t h T₀ t₀ T₁ t₁ z : ℝ) :=
  0.277*t^2+0.702*t-(0.3964*t^2+0.1983*t+(-0.786))+0.287682-T*t*z-h -
  max 0 (0.277-0.3964-(T₁-T₀)/(t₁-t₀)*z)*(t₁-t₀)^2/4

theorem bound (hg : Range γ) (T t h T₀ t₀ T₁ t₁ : ℝ) (ht : t ≤ 5.5)
    (lo : 0 ≤ margin T t h T₀ t₀ T₁ t₁ (1/0.543789))
    (hi : 0 ≤ margin T t h T₀ t₀ T₁ t₁ (1/0.5437645)) :
    h ≤ (rule γ).H T t - (rule γ).loss 0.3964 T₀ t₀ T₁ t₁ := by
  have ha := alpha_bounds hg
  have hp : 0 < (rule γ).α := lt_of_lt_of_le (by norm_num) ha.1
  let z := 1/(rule γ).α
  have hz : 1/0.543789 ≤ z := one_div_le_one_div_of_le hp ha.2
  have hu : z ≤ 1/0.5437645 := one_div_le_one_div_of_le (by norm_num) ha.1
  have hh : 0 ≤ margin T t h T₀ t₀ T₁ t₁ z := by
    unfold margin at *
    generalize 1/(0.543789:ℝ) = l at *
    generalize 1/(0.5437645:ℝ) = u at *
    have aux (x : ℝ) (hx : 0 ≤ margin T t h T₀ t₀ T₁ t₁ x) :
        0 ≤ 0.277*t^2+0.702*t-(0.3964*t^2+0.1983*t+(-0.786))+0.287682-T*t*x-h ∧
        0 ≤ 0.277*t^2+0.702*t-(0.3964*t^2+0.1983*t+(-0.786))+0.287682-T*t*x-h -
        (0.277-0.3964-(T₁-T₀)/(t₁-t₀)*x)*(t₁-t₀)^2/4 := by
      unfold margin at hx
      constructor
      · exact le_trans hx (sub_le_self _ (by positivity))
      · exact le_trans hx (sub_le_sub_left (div_le_div_of_nonneg_right
          (mul_le_mul_of_nonneg_right (le_max_right _ _) (sq_nonneg _)) (by norm_num)) _)
    have aff (a b : ℝ) (hl : 0 ≤ a+b*l) (hr : 0 ≤ a+b*u) : 0 ≤ a+b*z := by
      rcases le_total 0 b with h | h
      · exact hl.trans (by gcongr)
      · linarith only [hr,mul_le_mul_of_nonpos_left hu h]
    have h1 := aux l lo
    have h2 := aux u hi
    rw [max_def]
    split
    · let a := 0.277*t^2+0.702*t-(0.3964*t^2+0.1983*t+(-0.786))+0.287682-h -
          (0.277-0.3964)*(t₁-t₀)^2/4
      let b := -T*t+(T₁-T₀)/(t₁-t₀)*(t₁-t₀)^2/4
      have h3 := aff a b (by unfold a b; linarith only [h1.2]) (by unfold a b; linarith only [h2.2])
      unfold a b at h3
      linarith only [h3]
    · have h3 := aff (0.277*t^2+0.702*t-(0.3964*t^2+0.1983*t+(-0.786))+0.287682-h)
        (-T*t) (by linarith only [h1.1]) (by linarith only [h2.1])
      linarith only [h3]
  unfold margin at hh
  change h ≤ 0.277*t^2+0.702*t-Q t-Real.log 0.75-T*t/(rule γ).α -
    max 0 (0.277-0.3964-(T₁-T₀)/(t₁-t₀)/(rule γ).α)*(t₁-t₀)^2/4
  rw [quadratic ht, show T*t/(rule γ).α = T*t*z by unfold z; ring,
      show (T₁-T₀)/(t₁-t₀)/(rule γ).α = (T₁-T₀)/(t₁-t₀)*z by unfold z; ring]
  linarith only [hh,log_floor]
end Spencer.Harmonic.S1130
