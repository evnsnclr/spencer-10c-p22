import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan270

namespace Spencer.Empirical.A269673

theorem price270 : chart.good P270 :=
  Cubic.Price.certify chart q270 (by decide) checkedLeft270 checkedRight270

end Spencer.Empirical.A269673
