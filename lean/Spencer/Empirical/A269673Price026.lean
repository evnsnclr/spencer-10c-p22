import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan026

namespace Spencer.Empirical.A269673

theorem price026 : chart.good P026 :=
  Cubic.Price.certify chart q026 (by decide) checkedLeft026 checkedRight026

end Spencer.Empirical.A269673
