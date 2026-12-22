import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan308

namespace Spencer.Empirical.A269673

theorem price308 : chart.good P308 :=
  Cubic.Price.certify chart q308 (by decide) checkedLeft308 checkedRight308

end Spencer.Empirical.A269673
