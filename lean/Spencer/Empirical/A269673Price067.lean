import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan067

namespace Spencer.Empirical.A269673

theorem price067 : chart.good P067 :=
  Cubic.Price.certify chart q067 (by decide) checkedLeft067 checkedRight067

end Spencer.Empirical.A269673
