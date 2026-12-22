import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan233

namespace Spencer.Empirical.A269673

theorem price233 : chart.good P233 :=
  Cubic.Price.certify chart q233 (by decide) checkedLeft233 checkedRight233

end Spencer.Empirical.A269673
