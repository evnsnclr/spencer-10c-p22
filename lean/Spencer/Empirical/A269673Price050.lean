import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan050

namespace Spencer.Empirical.A269673

theorem price050 : chart.good P050 :=
  Cubic.Price.certify chart q050 (by decide) checkedLeft050 checkedRight050

end Spencer.Empirical.A269673
