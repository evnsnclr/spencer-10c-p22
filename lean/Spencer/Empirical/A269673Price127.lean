import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan127

namespace Spencer.Empirical.A269673

theorem price127 : chart.good P127 :=
  Cubic.Price.certify chart q127 (by decide) checkedLeft127 checkedRight127

end Spencer.Empirical.A269673
