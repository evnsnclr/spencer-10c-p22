import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan286

namespace Spencer.Empirical.A269673

theorem price286 : chart.good P286 :=
  Cubic.Price.certify chart q286 (by decide) checkedLeft286 checkedRight286

end Spencer.Empirical.A269673
