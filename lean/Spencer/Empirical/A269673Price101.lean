import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan101

namespace Spencer.Empirical.A269673

theorem price101 : chart.good P101 :=
  Cubic.Price.certify chart q101 (by decide) checkedLeft101 checkedRight101

end Spencer.Empirical.A269673
