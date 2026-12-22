import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan144

namespace Spencer.Empirical.A269673

theorem price144 : chart.good P144 :=
  Cubic.Price.certify chart q144 (by decide) checkedLeft144 checkedRight144

end Spencer.Empirical.A269673
