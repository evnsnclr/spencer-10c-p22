import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan168

namespace Spencer.Empirical.A269673

theorem price168 : chart.good P168 :=
  Cubic.Price.certify chart q168 (by decide) checkedLeft168 checkedRight168

end Spencer.Empirical.A269673
