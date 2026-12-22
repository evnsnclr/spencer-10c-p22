import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan326

namespace Spencer.Empirical.A269673

theorem price326 : chart.good P326 :=
  Cubic.Price.certify chart q326 (by decide) checkedLeft326 checkedRight326

end Spencer.Empirical.A269673
