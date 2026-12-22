import Spencer.Offset.Interior
import Spencer.Legendre.Margins
import Spencer.Offset.Frame

/-! # Terminal descent with one empirical moment and a displacement -/
open Set Finset Module
noncomputable section
namespace Spencer.Offset.Barrier
open Global.R295 (Profile cube cube_compact)
open Legendre (margins)

variable {n : ℕ} (m : Barrier) (R : Profile) (γ : ℝ) (A : Matrix (Fin n) (Fin n) ℝ)
  (u : Fin n → ℝ) (c : ℝ)

theorem descend {lo hi : ℝ} (hγ : 0 < γ) (hcurv : Curvature R γ)
    (hn : 0 < n) (ha : ∀ i j, |A i j| ≤ 1)
    (hlo : 0 < lo)
    (h₀ : ∃ z ∈ cube n, level R z ∈ Icc lo hi ∧
      (∀ i, m.a ≤ margins c (shifted γ A u z) i / √(level R z)) ∧
      m.cost (level R z) (margins c (shifted γ A u z)) < n) :
    ∃ x ∈ cube n, level R x = lo ∧
      (∀ i, m.a ≤ margins c (shifted γ A u x) i / √lo) ∧
      m.cost lo (margins c (shifted γ A u x)) < n := by
  have : NeZero n := ⟨hn.ne'⟩
  let Y := fun x => margins c (shifted γ A u x)
  have hy (i : Bool × Fin n) : Continuous (fun x => Y x i) := by
    rcases i with ⟨_|_,i⟩
    · exact continuous_const.sub (cont_shifted γ A u i)
    · exact continuous_const.add (cont_shifted γ A u i)
  obtain ⟨z,hz,hv,ho,hc⟩ := h₀
  have hf : m.feasible (cube n) (level R) Y lo hi z :=
    ⟨hz,hv,fun i => (le_div_iff₀ (Real.sqrt_pos.mpr (hlo.trans_le hv.1))).mp (ho i)⟩
  obtain ⟨x,hx,hs,hm⟩ := m.min_exists hlo (cube_compact n) (cont_level R) hy ⟨z,hf,hc⟩
  let b : Bool × Fin n → Profile.Space x :=
    fun i => if i.1 then vec R γ A x i.2 else -(vec R γ A x i.2)
  have he : level R x = lo := by
    apply le_antisymm _ hx.2.1.1
    by_contra! hlt
    apply m.no_min x hx hs hm hlo hlt (R.grad x) b
      (positive R x hn hx.1 (hlo.trans hlt)) (dimension R x hn hx.1)
    · rintro ⟨_|_,i⟩ <;> simpa [b] using vec_budget R γ A x hγ hcurv hn hx.1 ha i
    intro w
    refine ⟨R.line x w, by ext; simp [Profile.line], R.line_cube x hx.1 w,
      line_level R x hn hx.1 w,?_⟩
    rintro ⟨_|_,i⟩ t <;>
      simp [Y,b,margins,line_shifted,inner_neg_left] <;> ring
  exact ⟨x,hx.1,he,by rw [← he]; exact m.divided hlo hx,by rw [← he]; exact hs⟩

end Spencer.Offset.Barrier
