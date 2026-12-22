import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan138

namespace Spencer.Empirical.A269673

theorem price138 : chart.good P138 :=
  Cubic.Price.certify chart q138 (by decide) checkedLeft138 checkedRight138

end Spencer.Empirical.A269673
