import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan090

namespace Spencer.Empirical.A269673

theorem price090 : chart.good P090 :=
  Cubic.Price.certify chart q090 (by decide) checkedLeft090 checkedRight090

end Spencer.Empirical.A269673
