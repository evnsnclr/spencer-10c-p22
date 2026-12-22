import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan198

namespace Spencer.Empirical.A269673

theorem price198 : chart.good P198 :=
  Cubic.Price.certify chart q198 (by decide) checkedLeft198 checkedRight198

end Spencer.Empirical.A269673
