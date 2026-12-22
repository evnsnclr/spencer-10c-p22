import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan160

namespace Spencer.Empirical.A269673

theorem price160 : chart.good P160 :=
  Cubic.Price.certify chart q160 (by decide) checkedLeft160 checkedRight160

end Spencer.Empirical.A269673
