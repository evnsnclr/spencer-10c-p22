import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan190

namespace Spencer.Empirical.A269673

theorem price190 : chart.good P190 :=
  Cubic.Price.certify chart q190 (by decide) checkedLeft190 checkedRight190

end Spencer.Empirical.A269673
