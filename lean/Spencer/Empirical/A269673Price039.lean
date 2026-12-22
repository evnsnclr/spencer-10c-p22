import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan039

namespace Spencer.Empirical.A269673

theorem price039 : chart.good P039 :=
  Cubic.Price.certify chart q039 (by decide) checkedLeft039 checkedRight039

end Spencer.Empirical.A269673
