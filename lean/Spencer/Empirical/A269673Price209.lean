import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan209

namespace Spencer.Empirical.A269673

theorem price209 : chart.good P209 :=
  Cubic.Price.certify chart q209 (by decide) checkedLeft209 checkedRight209

end Spencer.Empirical.A269673
