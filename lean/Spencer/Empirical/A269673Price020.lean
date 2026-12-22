import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan020

namespace Spencer.Empirical.A269673

theorem price020 : chart.good P020 :=
  Cubic.Price.certify chart q020 (by decide) checkedLeft020 checkedRight020

end Spencer.Empirical.A269673
