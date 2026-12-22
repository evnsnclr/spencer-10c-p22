import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan195

namespace Spencer.Empirical.A269673

theorem price195 : chart.good P195 :=
  Cubic.Price.certify chart q195 (by decide) checkedLeft195 checkedRight195

end Spencer.Empirical.A269673
