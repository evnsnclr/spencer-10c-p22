import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan161

namespace Spencer.Empirical.A269673

theorem price161 : chart.good P161 :=
  Cubic.Price.certify chart q161 (by decide) checkedLeft161 checkedRight161

end Spencer.Empirical.A269673
