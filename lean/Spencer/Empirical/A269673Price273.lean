import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan273

namespace Spencer.Empirical.A269673

theorem price273 : chart.good P273 :=
  Cubic.Price.certify chart q273 (by decide) checkedLeft273 checkedRight273

end Spencer.Empirical.A269673
