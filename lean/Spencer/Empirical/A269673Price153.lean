import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan153

namespace Spencer.Empirical.A269673

theorem price153 : chart.good P153 :=
  Cubic.Price.certify chart q153 (by decide) checkedLeft153 checkedRight153

end Spencer.Empirical.A269673
