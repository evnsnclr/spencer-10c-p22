import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan293

namespace Spencer.Empirical.A269673

theorem price293 : chart.good P293 :=
  Cubic.Price.certify chart q293 (by decide) checkedLeft293 checkedRight293

end Spencer.Empirical.A269673
