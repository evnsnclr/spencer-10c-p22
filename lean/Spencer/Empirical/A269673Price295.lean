import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan295

namespace Spencer.Empirical.A269673

theorem price295 : chart.good P295 :=
  Cubic.Price.certify chart q295 (by decide) checkedLeft295 checkedRight295

end Spencer.Empirical.A269673
