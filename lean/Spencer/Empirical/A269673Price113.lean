import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan113

namespace Spencer.Empirical.A269673

theorem price113 : chart.good P113 :=
  Cubic.Price.certify chart q113 (by decide) checkedLeft113 checkedRight113

end Spencer.Empirical.A269673
