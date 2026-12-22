import Spencer.Offset.Data
import Spencer.Legendre.Truncate
open Spencer.Closing (cutoff_deriv)

/-! # Finite interval conditions for a shifted terminal profile -/
open Set
noncomputable section
namespace Spencer.Offset
open Legendre (Base d center)
open Harmonic.S1130 (Q)

/-- Finite checks on the raw profiles. The moving prices and scalar
comparisons use the zero extension of the compact corrections. -/
structure Compact (m : Base) (a b l k E : ℝ) : Prop where
  a_pos : 0 < a
  E_pos : 0 < E
  E_small : E < 1/2
  a_mid : a < 1.42
  mid_b : 1.42 < b
  l_b : l < b
  k_pos : 0 < k
  kb : 2 < k*b
  dp : ∀ t, HasDerivAt m.p (m.dp t) t
  ddp : ∀ t, HasDerivAt m.dp (m.ddp t) t
  du : ∀ t, HasDerivAt m.u (m.du t) t
  ddu : ∀ t, HasDerivAt m.du (m.ddu t) t
  u_zero : m.u l = 0
  du_zero : m.du l = 0
  ddu_zero : m.ddu l = 0
  dh : ∀ t, HasDerivAt m.h (m.dh t) t
  ddh : ∀ t, HasDerivAt m.dh (m.ddh t) t
  h_zero : m.h l = 0
  dh_zero : m.dh l = 0
  ddh_zero : m.ddh l = 0
  dj : ∀ t, HasDerivAt m.j (m.dj t) t
  ddj : ∀ t, HasDerivAt m.dj (m.ddj t) t
  j_zero : m.j l = 0
  dj_zero : m.dj l = 0
  ddj_zero : m.ddj l = 0
  p_pos : ∀ t ∈ Icc a b, 0 < m.p t
  dp_neg : ∀ t ∈ Icc a b, m.dp t < 0
  join : -k*m.p b < m.dp b
  J_pos : ∀ t ∈ Icc a l, 0 < m.J t
  h_bound : ∀ t ∈ Icc a l, |m.h t| ≤ m.J t * E
  dual : ∀ t ∈ Icc a l, m.h t ^ 2 ≤ 2 * m.u t * m.J t
  Y_pos : ∀ e ∈ Icc (-E) E, ∀ t ∈ Icc a l, 0 < m.Y e t
  major : ∀ t ∈ Icc 1.42 b, Real.exp (-Q t) ≤ (m.truncate l).Y 0 t
  stop : ∀ t ∈ Icc a 1.42, 0.75 ≤ (m.truncate l).Y 0 t
  tail : ∀ t, b ≤ t → Q b + k*(t-b) ≤ Q t
  S_pos : ∀ e ∈ Icc (-E) E, ∀ t ∈ Icc a b, 0 < (m.truncate l).S e t
  W_pos : ∀ e ∈ Icc (-E) E, ∀ t ∈ Icc a b, 0 < (m.truncate l).ddY e t
  prices : priceBounds (m.truncate l) a b k E

namespace Compact

variable {m : Base} {a b l k E : ℝ}
    (c : Compact m a b l k E)
include c

lemma a_b : a < b := c.a_mid.trans c.mid_b

lemma du_cut (t : ℝ) :
    HasDerivAt (m.extend b l k).u ((m.extend b l k).du t) t :=
  cutoff_deriv c.du c.u_zero c.du_zero t

lemma ddu_cut (t : ℝ) :
    HasDerivAt (m.extend b l k).du ((m.extend b l k).ddu t) t :=
  cutoff_deriv c.ddu c.du_zero c.ddu_zero t

lemma dh_cut (t : ℝ) :
    HasDerivAt (m.extend b l k).h ((m.extend b l k).dh t) t :=
  cutoff_deriv c.dh c.h_zero c.dh_zero t

lemma ddh_cut (t : ℝ) :
    HasDerivAt (m.extend b l k).dh ((m.extend b l k).ddh t) t :=
  cutoff_deriv c.ddh c.dh_zero c.ddh_zero t

lemma dj_cut (t : ℝ) :
    HasDerivAt (m.extend b l k).j ((m.extend b l k).dj t) t :=
  cutoff_deriv c.dj c.j_zero c.dj_zero t

lemma ddj_cut (t : ℝ) :
    HasDerivAt (m.extend b l k).dj ((m.extend b l k).ddj t) t :=
  cutoff_deriv c.ddj c.dj_zero c.ddj_zero t

end Compact
end Spencer.Offset
