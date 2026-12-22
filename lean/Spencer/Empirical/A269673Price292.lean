import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan292

namespace Spencer.Empirical.A269673

theorem price292 : chart.good P292 :=
  Cubic.Price.certify chart q292 (by decide) checkedLeft292 checkedRight292

end Spencer.Empirical.A269673
