import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan205

namespace Spencer.Empirical.A269673

theorem price205 : chart.good P205 :=
  Cubic.Price.certify chart q205 (by decide) checkedLeft205 checkedRight205

end Spencer.Empirical.A269673
