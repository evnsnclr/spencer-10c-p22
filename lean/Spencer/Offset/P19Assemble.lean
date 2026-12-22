import Spencer.Offset.P19Major

/-! # Combining the scalar profile checks and the moving inequalities -/

open Set
namespace Spencer.Offset.P19
open Harmonic.S1130 (Q)

theorem compact_of
    (hs : ∀ e ∈ Icc (-E) E, ∀ t ∈ Icc a b, 0 < (raw.truncate l).S e t)
    (hw : ∀ e ∈ Icc (-E) E, ∀ t ∈ Icc a b, 0 < (raw.truncate l).ddY e t)
    (hp : priceBounds (raw.truncate l) a b k E) :
    Compact raw a b l k E where
  a_pos := by norm_num [a]
  E_pos := by norm_num [E]
  E_small := by norm_num [E]
  a_mid := by norm_num [a]
  mid_b := by norm_num [b]
  l_b := by norm_num [l,b]
  k_pos := by norm_num [k]
  kb := by norm_num [k,b]
  dp := dp
  ddp := ddp
  du := du
  ddu := ddu
  u_zero := u_zero
  du_zero := du_zero
  ddu_zero := ddu_zero
  dh := dh
  ddh := ddh
  h_zero := h_zero
  dh_zero := dh_zero
  ddh_zero := ddh_zero
  dj := dj
  ddj := ddj
  j_zero := j_zero
  dj_zero := dj_zero
  ddj_zero := ddj_zero
  p_pos := p_pos
  dp_neg := dp_neg
  join := join
  J_pos := J_pos
  h_bound := h_bound
  dual := dual
  Y_pos := Y_pos
  major := major
  stop := stop
  tail := fun t ht => (Harmonic.S1130.tail ht).symm.le
  S_pos := hs
  W_pos := hw
  prices := hp

end Spencer.Offset.P19
