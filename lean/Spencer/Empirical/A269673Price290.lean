import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan290

namespace Spencer.Empirical.A269673

theorem price290 : chart.good P290 :=
  Cubic.Price.certify chart q290 (by decide) checkedLeft290 checkedRight290

end Spencer.Empirical.A269673
