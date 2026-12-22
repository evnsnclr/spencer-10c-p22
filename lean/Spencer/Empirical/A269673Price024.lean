import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan024

namespace Spencer.Empirical.A269673

theorem price024 : chart.good P024 :=
  Cubic.Price.certify chart q024 (by decide) checkedLeft024 checkedRight024

end Spencer.Empirical.A269673
