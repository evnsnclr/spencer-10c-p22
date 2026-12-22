import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan252

namespace Spencer.Empirical.A269673

theorem price252 : chart.good P252 :=
  Cubic.Price.certify chart q252 (by decide) checkedLeft252 checkedRight252

end Spencer.Empirical.A269673
