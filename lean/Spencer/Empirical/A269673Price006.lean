import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan006

namespace Spencer.Empirical.A269673

theorem price006 : chart.good P006 :=
  Cubic.Price.certify chart q006 (by decide) checkedLeft006 checkedRight006

end Spencer.Empirical.A269673
