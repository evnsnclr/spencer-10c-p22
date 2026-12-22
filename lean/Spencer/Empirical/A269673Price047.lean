import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan047

namespace Spencer.Empirical.A269673

theorem price047 : chart.good P047 :=
  Cubic.Price.certify chart q047 (by decide) checkedLeft047 checkedRight047

end Spencer.Empirical.A269673
