import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan053

namespace Spencer.Empirical.A269673

theorem price053 : chart.good P053 :=
  Cubic.Price.certify chart q053 (by decide) checkedLeft053 checkedRight053

end Spencer.Empirical.A269673
