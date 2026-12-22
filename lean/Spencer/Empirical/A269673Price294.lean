import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan294

namespace Spencer.Empirical.A269673

theorem price294 : chart.good P294 :=
  Cubic.Price.certify chart q294 (by decide) checkedLeft294 checkedRight294

end Spencer.Empirical.A269673
