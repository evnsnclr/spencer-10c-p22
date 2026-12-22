import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan223

namespace Spencer.Empirical.A269673

theorem price223 : chart.good P223 :=
  Cubic.Price.certify chart q223 (by decide) checkedLeft223 checkedRight223

end Spencer.Empirical.A269673
