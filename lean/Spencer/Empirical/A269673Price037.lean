import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan037

namespace Spencer.Empirical.A269673

theorem price037 : chart.good P037 :=
  Cubic.Price.certify chart q037 (by decide) checkedLeft037 checkedRight037

end Spencer.Empirical.A269673
