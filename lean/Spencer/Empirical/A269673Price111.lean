import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan111

namespace Spencer.Empirical.A269673

theorem price111 : chart.good P111 :=
  Cubic.Price.certify chart q111 (by decide) checkedLeft111 checkedRight111

end Spencer.Empirical.A269673
