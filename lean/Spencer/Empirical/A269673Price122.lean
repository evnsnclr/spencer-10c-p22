import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan122

namespace Spencer.Empirical.A269673

theorem price122 : chart.good P122 :=
  Cubic.Price.certify chart q122 (by decide) checkedLeft122 checkedRight122

end Spencer.Empirical.A269673
