import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan203

namespace Spencer.Empirical.A269673

theorem price203 : chart.good P203 :=
  Cubic.Price.certify chart q203 (by decide) checkedLeft203 checkedRight203

end Spencer.Empirical.A269673
