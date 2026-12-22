import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan318

namespace Spencer.Empirical.A269673

theorem price318 : chart.good P318 :=
  Cubic.Price.certify chart q318 (by decide) checkedLeft318 checkedRight318

end Spencer.Empirical.A269673
