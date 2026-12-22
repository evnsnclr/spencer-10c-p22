import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan310

namespace Spencer.Empirical.A269673

theorem price310 : chart.good P310 :=
  Cubic.Price.certify chart q310 (by decide) checkedLeft310 checkedRight310

end Spencer.Empirical.A269673
