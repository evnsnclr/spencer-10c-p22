import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan117

namespace Spencer.Empirical.A269673

theorem price117 : chart.good P117 :=
  Cubic.Price.certify chart q117 (by decide) checkedLeft117 checkedRight117

end Spencer.Empirical.A269673
