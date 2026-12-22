import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan282

namespace Spencer.Empirical.A269673

theorem price282 : chart.good P282 :=
  Cubic.Price.certify chart q282 (by decide) checkedLeft282 checkedRight282

end Spencer.Empirical.A269673
