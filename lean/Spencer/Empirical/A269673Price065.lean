import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan065

namespace Spencer.Empirical.A269673

theorem price065 : chart.good P065 :=
  Cubic.Price.certify chart q065 (by decide) checkedLeft065 checkedRight065

end Spencer.Empirical.A269673
