import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan112

namespace Spencer.Empirical.A269673

theorem price112 : chart.good P112 :=
  Cubic.Price.certify chart q112 (by decide) checkedLeft112 checkedRight112

end Spencer.Empirical.A269673
