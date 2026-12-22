import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan137

namespace Spencer.Empirical.A269673

theorem price137 : chart.good P137 :=
  Cubic.Price.certify chart q137 (by decide) checkedLeft137 checkedRight137

end Spencer.Empirical.A269673
