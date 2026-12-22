import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan307

namespace Spencer.Empirical.A269673

theorem price307 : chart.good P307 :=
  Cubic.Price.certify chart q307 (by decide) checkedLeft307 checkedRight307

end Spencer.Empirical.A269673
