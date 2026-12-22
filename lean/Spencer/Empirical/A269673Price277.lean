import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan277

namespace Spencer.Empirical.A269673

theorem price277 : chart.good P277 :=
  Cubic.Price.certify chart q277 (by decide) checkedLeft277 checkedRight277

end Spencer.Empirical.A269673
