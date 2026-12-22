import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan141

namespace Spencer.Empirical.A269673

theorem price141 : chart.good P141 :=
  Cubic.Price.certify chart q141 (by decide) checkedLeft141 checkedRight141

end Spencer.Empirical.A269673
