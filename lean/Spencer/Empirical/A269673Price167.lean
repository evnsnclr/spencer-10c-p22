import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan167

namespace Spencer.Empirical.A269673

theorem price167 : chart.good P167 :=
  Cubic.Price.certify chart q167 (by decide) checkedLeft167 checkedRight167

end Spencer.Empirical.A269673
