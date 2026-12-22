import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan174

namespace Spencer.Empirical.A269673

theorem price174 : chart.good P174 :=
  Cubic.Price.certify chart q174 (by decide) checkedLeft174 checkedRight174

end Spencer.Empirical.A269673
