import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan005

namespace Spencer.Empirical.A269673

theorem price005 : chart.good P005 :=
  Cubic.Price.certify chart q005 (by decide) checkedLeft005 checkedRight005

end Spencer.Empirical.A269673
