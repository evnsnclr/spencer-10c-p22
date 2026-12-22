import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan086

namespace Spencer.Empirical.A269673

theorem price086 : chart.good P086 :=
  Cubic.Price.certify chart q086 (by decide) checkedLeft086 checkedRight086

end Spencer.Empirical.A269673
