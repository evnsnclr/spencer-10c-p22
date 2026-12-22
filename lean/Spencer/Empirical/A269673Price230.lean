import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan230

namespace Spencer.Empirical.A269673

theorem price230 : chart.good P230 :=
  Cubic.Price.certify chart q230 (by decide) checkedLeft230 checkedRight230

end Spencer.Empirical.A269673
