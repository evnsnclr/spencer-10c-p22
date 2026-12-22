import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan109

namespace Spencer.Empirical.A269673

theorem price109 : chart.good P109 :=
  Cubic.Price.certify chart q109 (by decide) checkedLeft109 checkedRight109

end Spencer.Empirical.A269673
