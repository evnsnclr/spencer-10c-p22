import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan023

namespace Spencer.Empirical.A269673

theorem price023 : chart.good P023 :=
  Cubic.Price.certify chart q023 (by decide) checkedLeft023 checkedRight023

end Spencer.Empirical.A269673
