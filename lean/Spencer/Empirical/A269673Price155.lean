import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan155

namespace Spencer.Empirical.A269673

theorem price155 : chart.good P155 :=
  Cubic.Price.certify chart q155 (by decide) checkedLeft155 checkedRight155

end Spencer.Empirical.A269673
