import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan234

namespace Spencer.Empirical.A269673

theorem price234 : chart.good P234 :=
  Cubic.Price.certify chart q234 (by decide) checkedLeft234 checkedRight234

end Spencer.Empirical.A269673
