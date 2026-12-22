import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan264

namespace Spencer.Empirical.A269673

theorem price264 : chart.good P264 :=
  Cubic.Price.certify chart q264 (by decide) checkedLeft264 checkedRight264

end Spencer.Empirical.A269673
