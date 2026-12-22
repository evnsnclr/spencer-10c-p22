import Spencer.Offset.PriceTail
import Spencer.Offset.Support
/-! # Construction of a global barrier from finite interval checks -/

open Set
noncomputable section
namespace Spencer.Offset.Compact
open Spencer.Closing (cutoff)
open Legendre (Base d center)
open Harmonic.S1130 (Q)


variable {m : Base} {a b l k E : ℝ} (c : Compact m a b l k E)
include c

theorem major_global (t : ℝ) (ht : 1.42 ≤ t) :
    Real.exp (-Q t) ≤ (m.extend b l k).Y 0 t := by
  rcases le_or_gt t b with hb|hb
  · rw [m.extendY 0 hb]
    exact c.major t ⟨ht,hb⟩
  have hx := c.major b ⟨c.mid_b.le,le_rfl⟩
  have hp : Real.exp (-Q b) ≤ m.p b := by
    simpa [Base.Y,Base.YF,Base.truncate,cutoff,not_le.mpr c.l_b] using hx
  rw [m.Y_above _ hb (c.l_b.trans hb)]
  simp only [ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,zero_div,sub_zero,mul_one]
  rw [Base.outside]
  calc
    _ ≤ Real.exp (-Q b + -k*(t-b)) :=
      Real.exp_le_exp.mpr (by linarith only [c.tail t hb.le])
    _ ≤ _ := by
      rw [Real.exp_add]
      exact mul_le_mul_of_nonneg_right hp (Real.exp_pos _).le

theorem stop_global (t : ℝ) (ht : t ∈ Icc a 1.42) :
    0.75 ≤ (m.extend b l k).Y 0 t := by
  rw [m.extendY 0 (ht.2.trans c.mid_b.le)]
  exact c.stop t ht

def barrier : Barrier where
  toBase := m.extend b l k
  a := a
  E := E
  a_pos := c.a_pos
  E_pos := c.E_pos
  E_small := c.E_small
  p_pos := c.positive
  p_anti := c.antitone
  p_cont := c.continuous_p
  u_cont := c.continuous_u
  h_cont := c.continuous_h
  j_cont := c.continuous_j
  J_pos := c.positiveJ
  h_bound := by
    intro t ht
    rcases le_or_gt t l with h|h
    · simpa only [Base.J,Base.extend,Base.truncate,cutoff,if_pos h,if_pos (h.trans c.l_b.le)]
        using c.h_bound t ⟨ht,h⟩
    · have hh : (m.extend b l k).h t = 0 := if_neg (not_le.mpr h)
      rw [hh,abs_zero]
      exact (mul_pos (c.positiveJ _ ht) c.E_pos).le
  dual := by
    intro t ht
    rcases le_or_gt t l with h|h
    · simpa only [Base.J,Base.extend,Base.truncate,cutoff,if_pos h,if_pos (h.trans c.l_b.le)]
        using c.dual t ⟨ht,h⟩
    · simp [Base.extend,Base.truncate,cutoff,not_le.mpr h]
  Y_pos := by
    intro e he t ht
    rcases le_or_gt t l with h|h
    · simpa only [Base.Y,Base.YF,Base.extend,Base.truncate,cutoff,if_pos h,if_pos (h.trans c.l_b.le)]
        using c.Y_pos e he t ⟨ht,h⟩
    · have hy : (m.extend b l k).Y e t = (m.extend b l k).p t * (1-e^2/2) := by
        simp only [Base.Y,Base.YF,Base.extend,Base.truncate,cutoff,if_neg (not_le.mpr h)]
        ring
      rw [hy]
      exact mul_pos (c.positive _ ht) (c.factor_pos he)
  major := c.major_global
  stop := c.stop_global
  S_pos := c.drift_pos
  W_pos := c.curvature_pos
  prices := c.priced
  support := c.support

end Spencer.Offset.Compact
