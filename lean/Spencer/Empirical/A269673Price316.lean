import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan316

namespace Spencer.Empirical.A269673

theorem price316 : chart.good P316 :=
  Cubic.Price.certify chart q316 (by decide) checkedLeft316 checkedRight316

end Spencer.Empirical.A269673
