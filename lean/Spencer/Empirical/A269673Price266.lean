import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan266

namespace Spencer.Empirical.A269673

theorem price266 : chart.good P266 :=
  Cubic.Price.certify chart q266 (by decide) checkedLeft266 checkedRight266

end Spencer.Empirical.A269673
