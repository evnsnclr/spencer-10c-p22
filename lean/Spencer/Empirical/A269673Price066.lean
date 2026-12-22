import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan066

namespace Spencer.Empirical.A269673

theorem price066 : chart.good P066 :=
  Cubic.Price.certify chart q066 (by decide) checkedLeft066 checkedRight066

end Spencer.Empirical.A269673
