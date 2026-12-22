import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan103

namespace Spencer.Empirical.A269673

theorem price103 : chart.good P103 :=
  Cubic.Price.certify chart q103 (by decide) checkedLeft103 checkedRight103

end Spencer.Empirical.A269673
