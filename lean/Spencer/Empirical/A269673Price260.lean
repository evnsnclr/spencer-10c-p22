import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan260

namespace Spencer.Empirical.A269673

theorem price260 : chart.good P260 :=
  Cubic.Price.certify chart q260 (by decide) checkedLeft260 checkedRight260

end Spencer.Empirical.A269673
