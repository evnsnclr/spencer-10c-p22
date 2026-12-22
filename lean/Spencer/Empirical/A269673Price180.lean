import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan180

namespace Spencer.Empirical.A269673

theorem price180 : chart.good P180 :=
  Cubic.Price.certify chart q180 (by decide) checkedLeft180 checkedRight180

end Spencer.Empirical.A269673
