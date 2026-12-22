import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan220

namespace Spencer.Empirical.A269673

theorem price220 : chart.good P220 :=
  Cubic.Price.certify chart q220 (by decide) checkedLeft220 checkedRight220

end Spencer.Empirical.A269673
