import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan156

namespace Spencer.Empirical.A269673

theorem price156 : chart.good P156 :=
  Cubic.Price.certify chart q156 (by decide) checkedLeft156 checkedRight156

end Spencer.Empirical.A269673
