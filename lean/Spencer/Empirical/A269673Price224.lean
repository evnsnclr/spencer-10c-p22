import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan224

namespace Spencer.Empirical.A269673

theorem price224 : chart.good P224 :=
  Cubic.Price.certify chart q224 (by decide) checkedLeft224 checkedRight224

end Spencer.Empirical.A269673
