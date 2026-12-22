import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan181

namespace Spencer.Empirical.A269673

theorem price181 : chart.good P181 :=
  Cubic.Price.certify chart q181 (by decide) checkedLeft181 checkedRight181

end Spencer.Empirical.A269673
