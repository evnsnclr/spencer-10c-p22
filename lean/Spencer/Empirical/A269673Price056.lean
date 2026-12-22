import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan056

namespace Spencer.Empirical.A269673

theorem price056 : chart.good P056 :=
  Cubic.Price.certify chart q056 (by decide) checkedLeft056 checkedRight056

end Spencer.Empirical.A269673
