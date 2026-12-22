import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan130

namespace Spencer.Empirical.A269673

theorem price130 : chart.good P130 :=
  Cubic.Price.certify chart q130 (by decide) checkedLeft130 checkedRight130

end Spencer.Empirical.A269673
