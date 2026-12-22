import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan186

namespace Spencer.Empirical.A269673

theorem price186 : chart.good P186 :=
  Cubic.Price.certify chart q186 (by decide) checkedLeft186 checkedRight186

end Spencer.Empirical.A269673
