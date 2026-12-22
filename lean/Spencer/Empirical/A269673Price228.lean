import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan228

namespace Spencer.Empirical.A269673

theorem price228 : chart.good P228 :=
  Cubic.Price.certify chart q228 (by decide) checkedLeft228 checkedRight228

end Spencer.Empirical.A269673
