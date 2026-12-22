import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan019

namespace Spencer.Empirical.A269673

theorem price019 : chart.good P019 :=
  Cubic.Price.certify chart q019 (by decide) checkedLeft019 checkedRight019

end Spencer.Empirical.A269673
