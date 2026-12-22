import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan211

namespace Spencer.Empirical.A269673

theorem price211 : chart.good P211 :=
  Cubic.Price.certify chart q211 (by decide) checkedLeft211 checkedRight211

end Spencer.Empirical.A269673
