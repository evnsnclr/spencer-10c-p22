import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan164

namespace Spencer.Empirical.A269673

theorem price164 : chart.good P164 :=
  Cubic.Price.certify chart q164 (by decide) checkedLeft164 checkedRight164

end Spencer.Empirical.A269673
