import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan250

namespace Spencer.Empirical.A269673

theorem price250 : chart.good P250 :=
  Cubic.Price.certify chart q250 (by decide) checkedLeft250 checkedRight250

end Spencer.Empirical.A269673
