import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan088

namespace Spencer.Empirical.A269673

theorem price088 : chart.good P088 :=
  Cubic.Price.certify chart q088 (by decide) checkedLeft088 checkedRight088

end Spencer.Empirical.A269673
