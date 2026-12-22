import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan239

namespace Spencer.Empirical.A269673

theorem price239 : chart.good P239 :=
  Cubic.Price.certify chart q239 (by decide) checkedLeft239 checkedRight239

end Spencer.Empirical.A269673
