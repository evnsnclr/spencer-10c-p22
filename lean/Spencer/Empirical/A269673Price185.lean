import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan185

namespace Spencer.Empirical.A269673

theorem price185 : chart.good P185 :=
  Cubic.Price.certify chart q185 (by decide) checkedLeft185 checkedRight185

end Spencer.Empirical.A269673
