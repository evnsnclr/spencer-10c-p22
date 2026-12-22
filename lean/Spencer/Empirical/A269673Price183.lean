import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan183

namespace Spencer.Empirical.A269673

theorem price183 : chart.good P183 :=
  Cubic.Price.certify chart q183 (by decide) checkedLeft183 checkedRight183

end Spencer.Empirical.A269673
