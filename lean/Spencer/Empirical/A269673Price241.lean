import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan241

namespace Spencer.Empirical.A269673

theorem price241 : chart.good P241 :=
  Cubic.Price.certify chart q241 (by decide) checkedLeft241 checkedRight241

end Spencer.Empirical.A269673
