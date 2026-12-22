import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan152

namespace Spencer.Empirical.A269673

theorem price152 : chart.good P152 :=
  Cubic.Price.certify chart q152 (by decide) checkedLeft152 checkedRight152

end Spencer.Empirical.A269673
