import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan045

namespace Spencer.Empirical.A269673

theorem price045 : chart.good P045 :=
  Cubic.Price.certify chart q045 (by decide) checkedLeft045 checkedRight045

end Spencer.Empirical.A269673
