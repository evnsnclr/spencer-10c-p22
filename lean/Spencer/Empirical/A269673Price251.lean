import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan251

namespace Spencer.Empirical.A269673

theorem price251 : chart.good P251 :=
  Cubic.Price.certify chart q251 (by decide) checkedLeft251 checkedRight251

end Spencer.Empirical.A269673
