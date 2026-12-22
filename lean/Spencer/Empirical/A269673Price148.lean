import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan148

namespace Spencer.Empirical.A269673

theorem price148 : chart.good P148 :=
  Cubic.Price.certify chart q148 (by decide) checkedLeft148 checkedRight148

end Spencer.Empirical.A269673
