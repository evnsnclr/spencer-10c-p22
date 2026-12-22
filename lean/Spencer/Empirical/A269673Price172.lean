import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan172

namespace Spencer.Empirical.A269673

theorem price172 : chart.good P172 :=
  Cubic.Price.certify chart q172 (by decide) checkedLeft172 checkedRight172

end Spencer.Empirical.A269673
