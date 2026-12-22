import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan278

namespace Spencer.Empirical.A269673

theorem price278 : chart.good P278 :=
  Cubic.Price.certify chart q278 (by decide) checkedLeft278 checkedRight278

end Spencer.Empirical.A269673
