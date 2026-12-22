import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan258

namespace Spencer.Empirical.A269673

theorem price258 : chart.good P258 :=
  Cubic.Price.certify chart q258 (by decide) checkedLeft258 checkedRight258

end Spencer.Empirical.A269673
