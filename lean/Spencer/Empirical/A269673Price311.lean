import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan311

namespace Spencer.Empirical.A269673

theorem price311 : chart.good P311 :=
  Cubic.Price.certify chart q311 (by decide) checkedLeft311 checkedRight311

end Spencer.Empirical.A269673
