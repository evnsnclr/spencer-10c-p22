import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan140

namespace Spencer.Empirical.A269673

theorem price140 : chart.good P140 :=
  Cubic.Price.certify chart q140 (by decide) checkedLeft140 checkedRight140

end Spencer.Empirical.A269673
