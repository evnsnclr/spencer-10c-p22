import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan043

namespace Spencer.Empirical.A269673

theorem price043 : chart.good P043 :=
  Cubic.Price.certify chart q043 (by decide) checkedLeft043 checkedRight043

end Spencer.Empirical.A269673
