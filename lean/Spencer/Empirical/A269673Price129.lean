import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan129

namespace Spencer.Empirical.A269673

theorem price129 : chart.good P129 :=
  Cubic.Price.certify chart q129 (by decide) checkedLeft129 checkedRight129

end Spencer.Empirical.A269673
