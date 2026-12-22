import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan327

namespace Spencer.Empirical.A269673

theorem price327 : chart.good P327 :=
  Cubic.Price.certify chart q327 (by decide) checkedLeft327 checkedRight327

end Spencer.Empirical.A269673
