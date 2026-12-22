import Spencer.Harmonic.Pair00
import Spencer.Harmonic.Pair01
import Spencer.Harmonic.Pair02
import Spencer.Harmonic.Pair03
import Spencer.Harmonic.Pair04
import Spencer.Harmonic.Pair05
import Spencer.Harmonic.Pair06
import Spencer.Harmonic.Pair07
import Spencer.Harmonic.Pair08
import Spencer.Harmonic.Pair09
import Spencer.Harmonic.Pair10
import Spencer.Harmonic.Pair11
import Spencer.Harmonic.Pair12
import Spencer.Harmonic.Pair13
import Spencer.Harmonic.Pair14
import Spencer.Harmonic.Pair15
import Spencer.Harmonic.Pair16
import Spencer.Harmonic.Pair17
import Spencer.Harmonic.Pair18
import Spencer.Harmonic.Pair19
import Spencer.Harmonic.Pair20
import Spencer.Harmonic.Pair21
import Spencer.Harmonic.Pair22
import Spencer.Harmonic.Pair23
import Spencer.Harmonic.Pair24
import Spencer.Harmonic.Pair25
import Spencer.Harmonic.Pair26
import Spencer.Harmonic.Pair27
import Spencer.Harmonic.Pair28
import Spencer.Harmonic.Pair29
import Spencer.Harmonic.Pair30
import Spencer.Harmonic.Pair31
import Spencer.Harmonic.Pair32
import Spencer.Harmonic.Pair33
import Spencer.Harmonic.Pair34
open Set
noncomputable section
namespace Spencer.Harmonic.S1130
set_option maxHeartbeats 2000000

structure GridProof : Prop where
  v0 : Verified Pair00.m
  v1 : Verified Pair00.n
  v2 : Verified Pair01.m
  v3 : Verified Pair01.n
  v4 : Verified Pair02.m
  v5 : Verified Pair02.n
  v6 : Verified Pair03.m
  v7 : Verified Pair03.n
  v8 : Verified Pair04.m
  v9 : Verified Pair04.n
  v10 : Verified Pair05.m
  v11 : Verified Pair05.n
  v12 : Verified Pair06.m
  v13 : Verified Pair06.n
  v14 : Verified Pair07.m
  v15 : Verified Pair07.n
  v16 : Verified Pair08.m
  v17 : Verified Pair08.n
  v18 : Verified Pair09.m
  v19 : Verified Pair09.n
  v20 : Verified Pair10.m
  v21 : Verified Pair10.n
  v22 : Verified Pair11.m
  v23 : Verified Pair11.n
  v24 : Verified Pair12.m
  v25 : Verified Pair12.n
  v26 : Verified Pair13.m
  v27 : Verified Pair13.n
  v28 : Verified Pair14.m
  v29 : Verified Pair14.n
  v30 : Verified Pair15.m
  v31 : Verified Pair15.n
  v32 : Verified Pair16.m
  v33 : Verified Pair16.n
  v34 : Verified Pair17.m
  v35 : Verified Pair17.n
  v36 : Verified Pair18.m
  v37 : Verified Pair18.n
  v38 : Verified Pair19.m
  v39 : Verified Pair19.n
  v40 : Verified Pair20.m
  v41 : Verified Pair20.n
  v42 : Verified Pair21.m
  v43 : Verified Pair21.n
  v44 : Verified Pair22.m
  v45 : Verified Pair22.n
  v46 : Verified Pair23.m
  v47 : Verified Pair23.n
  v48 : Verified Pair24.m
  v49 : Verified Pair24.n
  v50 : Verified Pair25.m
  v51 : Verified Pair25.n
  v52 : Verified Pair26.m
  v53 : Verified Pair26.n
  v54 : Verified Pair27.m
  v55 : Verified Pair27.n
  v56 : Verified Pair28.m
  v57 : Verified Pair28.n
  v58 : Verified Pair29.m
  v59 : Verified Pair29.n
  v60 : Verified Pair30.m
  v61 : Verified Pair30.n
  v62 : Verified Pair31.m
  v63 : Verified Pair31.n
  v64 : Verified Pair32.m
  v65 : Verified Pair32.n
  v66 : Verified Pair33.m
  v67 : Verified Pair33.n
  v68 : Verified Pair34.m
  v69 : Verified Pair34.n

theorem scalar_of_grid {γ : ℝ} (hg : Range γ) (p : GridProof) : Scalar (rule γ) := by
  have h0 : (rule γ).t₀ = Pair00.m.t := by norm_num [rule,Pair00.m,Node.t]
  have h1 : Pair34.n.t = 5.5 := by norm_num [Pair34.n,Node.t]
  apply (Pair34.checked hg p.v68 p.v69).scalar (k:=4.32544) (regular γ hg.pos) bands_cover
  · rw [h0]
    exact (Rule.OnRange.append (Rule.OnRange.append (Rule.OnRange.append (Rule.OnRange.append (Rule.OnRange.append (Pair00.joined hg p.v0 p.v1) (Pair01.joined hg p.v2 p.v3)) (Rule.OnRange.append (Pair02.joined hg p.v4 p.v5) (Pair03.joined hg p.v6 p.v7))) (Rule.OnRange.append (Rule.OnRange.append (Pair04.joined hg p.v8 p.v9) (Pair05.joined hg p.v10 p.v11)) (Rule.OnRange.append (Pair06.joined hg p.v12 p.v13) (Pair07.joined hg p.v14 p.v15)))) (Rule.OnRange.append (Rule.OnRange.append (Rule.OnRange.append (Pair08.joined hg p.v16 p.v17) (Pair09.joined hg p.v18 p.v19)) (Rule.OnRange.append (Pair10.joined hg p.v20 p.v21) (Pair11.joined hg p.v22 p.v23))) (Rule.OnRange.append (Rule.OnRange.append (Pair12.joined hg p.v24 p.v25) (Pair13.joined hg p.v26 p.v27)) (Rule.OnRange.append (Pair14.joined hg p.v28 p.v29) (Rule.OnRange.append (Pair15.joined hg p.v30 p.v31) (Pair16.joined hg p.v32 p.v33)))))) (Rule.OnRange.append (Rule.OnRange.append (Rule.OnRange.append (Rule.OnRange.append (Pair17.joined hg p.v34 p.v35) (Pair18.joined hg p.v36 p.v37)) (Rule.OnRange.append (Pair19.joined hg p.v38 p.v39) (Pair20.joined hg p.v40 p.v41))) (Rule.OnRange.append (Rule.OnRange.append (Pair21.joined hg p.v42 p.v43) (Pair22.joined hg p.v44 p.v45)) (Rule.OnRange.append (Pair23.joined hg p.v46 p.v47) (Rule.OnRange.append (Pair24.joined hg p.v48 p.v49) (Pair25.joined hg p.v50 p.v51))))) (Rule.OnRange.append (Rule.OnRange.append (Rule.OnRange.append (Pair26.joined hg p.v52 p.v53) (Pair27.joined hg p.v54 p.v55)) (Rule.OnRange.append (Pair28.joined hg p.v56 p.v57) (Pair29.joined hg p.v58 p.v59))) (Rule.OnRange.append (Rule.OnRange.append (Pair30.joined hg p.v60 p.v61) (Pair31.joined hg p.v62 p.v63)) (Rule.OnRange.append (Pair32.joined hg p.v64 p.v65) (Rule.OnRange.append (Pair33.joined hg p.v66 p.v67) (Pair34.joined hg p.v68 p.v69)))))))
  · have h := (alpha_bounds hg).2
    have hp := lt_of_lt_of_le (show (0:ℝ) < 0.5437645 by norm_num) (alpha_bounds hg).1
    change 4.32544 ≤ 2*0.277*Pair34.n.t+0.702-Pair34.n.T/(rule γ).α
    rw [h1,le_sub_comm,div_le_iff₀ hp]
    norm_num [Pair34.n,Node.T]
    linarith
  · rw [h1]
    exact fun t ht => tail ht
#print axioms scalar_of_grid
end Spencer.Harmonic.S1130
