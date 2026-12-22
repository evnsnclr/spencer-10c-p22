import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan302

namespace Spencer.Empirical.A269673

theorem price302 : chart.good P302 :=
  Cubic.Price.certify chart q302 (by decide) checkedLeft302 checkedRight302

end Spencer.Empirical.A269673
