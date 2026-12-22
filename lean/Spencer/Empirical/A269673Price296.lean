import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan296

namespace Spencer.Empirical.A269673

theorem price296 : chart.good P296 :=
  Cubic.Price.certify chart q296 (by decide) checkedLeft296 checkedRight296

end Spencer.Empirical.A269673
