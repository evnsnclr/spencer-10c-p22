import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan069

namespace Spencer.Empirical.A269673

theorem price069 : chart.good P069 :=
  Cubic.Price.certify chart q069 (by decide) checkedLeft069 checkedRight069

end Spencer.Empirical.A269673
