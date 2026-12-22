import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan288

namespace Spencer.Empirical.A269673

theorem price288 : chart.good P288 :=
  Cubic.Price.certify chart q288 (by decide) checkedLeft288 checkedRight288

end Spencer.Empirical.A269673
