import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan131

namespace Spencer.Empirical.A269673

theorem price131 : chart.good P131 :=
  Cubic.Price.certify chart q131 (by decide) checkedLeft131 checkedRight131

end Spencer.Empirical.A269673
