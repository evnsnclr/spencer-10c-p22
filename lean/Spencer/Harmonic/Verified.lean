import Spencer.Harmonic.Bridge
open Set
noncomputable section
namespace Spencer.Harmonic.S1130
set_option maxHeartbeats 2000000

structure Verified (n : Node) : Prop where
  cosine : n.sharp = true
  line0 : n.Held (0) 0 0 16384
  line1 : n.Held (550) 0 0 16384
  line2 : n.Held (0) 0 0 16384
  line3 : n.Held (-550) 0 0 16384
  line4 : n.Held (550) 550 0 16384
  line5 : n.Held (850) 550 0 16384
  line6 : n.Held (-550) 550 0 16384
  line7 : n.Held (-850) 550 0 16384
  line8 : n.Held (850) 850 0 16384
  line9 : n.Held (950) 850 0 16384
  line10 : n.Held (-850) 850 0 16384
  line11 : n.Held (-950) 850 0 16384
  line12 : n.Held (950) 950 0 16384
  line13 : n.Held (997) 950 0 16384
  line14 : n.Held (-950) 950 0 16384
  line15 : n.Held (-997) 950 0 16384
  line16 : n.Held (997) 997 0 16384
  line17 : n.Held (1000) 997 0 16384
  line18 : n.Held (-997) 997 0 16384
  line19 : n.Held (-1000) 997 0 16384

theorem endpoint {γ : ℝ} (hg : Range γ) (n : Node) (v : Verified n)
    (ht : 0 ≤ n.t) (he : 0 ≤ n.η) (hh : -0.277*(1.42:ℝ)^2 ≤ n.H)
    (hk : 0.406 ≤ 0.5437645*(2*0.277*n.t+0.702)-n.T) :
    (rule γ).EndCheck bands n.T n.t n.η n.H := by
  have hk' := k_bounds hg n.T n.t ht hk
  refine ⟨hk'.1,hk'.2,n.sharp_sound hg v.cosine,hh,?_⟩
  intro b hb
  simp only [bands,List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl|rfl|rfl|rfl|rfl
  · intro x hx
    refine ⟨?_,?_,?_,?_⟩
    · have h := v.line0.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line1.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line2.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line3.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
  · intro x hx
    refine ⟨?_,?_,?_,?_⟩
    · have h := v.line4.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line5.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line6.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line7.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
  · intro x hx
    refine ⟨?_,?_,?_,?_⟩
    · have h := v.line8.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line9.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line10.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line11.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
  · intro x hx
    refine ⟨?_,?_,?_,?_⟩
    · have h := v.line12.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line13.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line14.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line15.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
  · intro x hx
    refine ⟨?_,?_,?_,?_⟩
    · have h := v.line16.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line17.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line18.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h
    · have h := v.line19.finish hg (by norm_num [mem_Icc]) he x hx
      norm_num at h ⊢
      exact h

theorem panel {γ : ℝ} (hg : Range γ) (m n : Node) (vm : Verified m) (vn : Verified n)
    (h : m.t < n.t) (hl : 0 ≤ m.t) (hr : n.t ≤ 5.5)
    (he : m.η = n.η) (hw : m.η ∈ Icc (0:ℝ) (1/2))
    (hm : -0.277*(1.42:ℝ)^2 ≤ m.H) (hn : -0.277*(1.42:ℝ)^2 ≤ n.H)
    (km : 0.406 ≤ 0.5437645*(2*0.277*m.t+0.702)-m.T)
    (kn : 0.406 ≤ 0.5437645*(2*0.277*n.t+0.702)-n.T)
    (m1 : 0 ≤ margin m.T m.t m.H m.T m.t n.T n.t (1/0.543789))
    (m2 : 0 ≤ margin m.T m.t m.H m.T m.t n.T n.t (1/0.5437645))
    (n1 : 0 ≤ margin n.T n.t n.H m.T m.t n.T n.t (1/0.543789))
    (n2 : 0 ≤ margin n.T n.t n.H m.T m.t n.T n.t (1/0.5437645)) :
    (rule γ).Panel bands 0.3964 m.T m.t n.T n.t m.η m.H n.H := by
  refine ⟨h,hw,endpoint hg m vm hl hw.1 hm km,?_,bound hg _ _ _ _ _ _ _ (h.le.trans hr) m1 m2,
    bound hg _ _ _ _ _ _ _ hr n1 n2⟩
  rw [he]
  exact endpoint hg n vn (hl.trans h.le) (he ▸ hw.1) hn kn

end Spencer.Harmonic.S1130
