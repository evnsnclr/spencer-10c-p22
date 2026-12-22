import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan300

namespace Spencer.Empirical.A269673

theorem price300 : chart.good P300 :=
  Cubic.Price.certify chart q300 (by decide) checkedLeft300 checkedRight300

end Spencer.Empirical.A269673
