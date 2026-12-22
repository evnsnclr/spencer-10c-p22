import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan200

namespace Spencer.Empirical.A269673

theorem price200 : chart.good P200 :=
  Cubic.Price.certify chart q200 (by decide) checkedLeft200 checkedRight200

end Spencer.Empirical.A269673
