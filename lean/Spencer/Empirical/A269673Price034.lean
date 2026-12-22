import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan034

namespace Spencer.Empirical.A269673

theorem price034 : chart.good P034 :=
  Cubic.Price.certify chart q034 (by decide) checkedLeft034 checkedRight034

end Spencer.Empirical.A269673
