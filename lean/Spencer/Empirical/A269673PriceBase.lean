import Spencer.Empirical.A269673Data
import Spencer.Empirical.CubicPanel

namespace Spencer.Empirical.A269673
open Cubic.Price

def priceData : Source :=
  ⟨Lnum,hnum,gnum,jnum,pnum,538041777,2411958223,10000000000,100000000000000,24119582230000,by decide,by decide,by decide,by decide⟩

noncomputable def chart : Chart priceData where
  lo := lo
  Δ := Δ
  D := D
  hlo := by norm_num [priceData,lo]
  hΔ := by norm_num [priceData,Δ]
  hr := by norm_num [lo,Δ]
  hd := by norm_num [priceData,D]
  hdv := by norm_num [priceData,D,Δ]

end Spencer.Empirical.A269673
