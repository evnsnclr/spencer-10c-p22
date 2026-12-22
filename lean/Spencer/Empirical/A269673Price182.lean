import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan182

namespace Spencer.Empirical.A269673

theorem price182 : chart.good P182 :=
  Cubic.Price.certify chart q182 (by decide) checkedLeft182 checkedRight182

end Spencer.Empirical.A269673
