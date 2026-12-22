import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan242

namespace Spencer.Empirical.A269673

theorem price242 : chart.good P242 :=
  Cubic.Price.certify chart q242 (by decide) checkedLeft242 checkedRight242

end Spencer.Empirical.A269673
