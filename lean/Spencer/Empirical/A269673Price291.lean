import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan291

namespace Spencer.Empirical.A269673

theorem price291 : chart.good P291 :=
  Cubic.Price.certify chart q291 (by decide) checkedLeft291 checkedRight291

end Spencer.Empirical.A269673
