import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan116

namespace Spencer.Empirical.A269673

theorem price116 : chart.good P116 :=
  Cubic.Price.certify chart q116 (by decide) checkedLeft116 checkedRight116

end Spencer.Empirical.A269673
