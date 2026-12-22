import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan151

namespace Spencer.Empirical.A269673

theorem price151 : chart.good P151 :=
  Cubic.Price.certify chart q151 (by decide) checkedLeft151 checkedRight151

end Spencer.Empirical.A269673
