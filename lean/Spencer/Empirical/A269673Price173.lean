import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan173

namespace Spencer.Empirical.A269673

theorem price173 : chart.good P173 :=
  Cubic.Price.certify chart q173 (by decide) checkedLeft173 checkedRight173

end Spencer.Empirical.A269673
