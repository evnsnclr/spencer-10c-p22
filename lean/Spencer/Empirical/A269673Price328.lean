import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan328

namespace Spencer.Empirical.A269673

theorem price328 : chart.good P328 :=
  Cubic.Price.certify chart q328 (by decide) checkedLeft328 checkedRight328

end Spencer.Empirical.A269673
