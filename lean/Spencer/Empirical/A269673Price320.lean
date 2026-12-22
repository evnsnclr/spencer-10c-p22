import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan320

namespace Spencer.Empirical.A269673

theorem price320 : chart.good P320 :=
  Cubic.Price.certify chart q320 (by decide) checkedLeft320 checkedRight320

end Spencer.Empirical.A269673
