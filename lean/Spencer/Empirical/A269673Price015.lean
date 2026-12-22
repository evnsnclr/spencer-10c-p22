import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan015

namespace Spencer.Empirical.A269673

theorem price015 : chart.good P015 :=
  Cubic.Price.certify chart q015 (by decide) checkedLeft015 checkedRight015

end Spencer.Empirical.A269673
