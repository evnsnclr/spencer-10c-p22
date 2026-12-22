import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan044

namespace Spencer.Empirical.A269673

theorem price044 : chart.good P044 :=
  Cubic.Price.certify chart q044 (by decide) checkedLeft044 checkedRight044

end Spencer.Empirical.A269673
