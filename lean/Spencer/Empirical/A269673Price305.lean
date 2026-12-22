import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan305

namespace Spencer.Empirical.A269673

theorem price305 : chart.good P305 :=
  Cubic.Price.certify chart q305 (by decide) checkedLeft305 checkedRight305

end Spencer.Empirical.A269673
