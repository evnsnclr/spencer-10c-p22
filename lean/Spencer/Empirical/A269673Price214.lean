import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan214

namespace Spencer.Empirical.A269673

theorem price214 : chart.good P214 :=
  Cubic.Price.certify chart q214 (by decide) checkedLeft214 checkedRight214

end Spencer.Empirical.A269673
