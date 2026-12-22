import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan134

namespace Spencer.Empirical.A269673

theorem price134 : chart.good P134 :=
  Cubic.Price.certify chart q134 (by decide) checkedLeft134 checkedRight134

end Spencer.Empirical.A269673
