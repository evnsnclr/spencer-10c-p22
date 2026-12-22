import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan098

namespace Spencer.Empirical.A269673

theorem price098 : chart.good P098 :=
  Cubic.Price.certify chart q098 (by decide) checkedLeft098 checkedRight098

end Spencer.Empirical.A269673
