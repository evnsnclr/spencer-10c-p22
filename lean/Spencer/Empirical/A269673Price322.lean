import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan322

namespace Spencer.Empirical.A269673

theorem price322 : chart.good P322 :=
  Cubic.Price.certify chart q322 (by decide) checkedLeft322 checkedRight322

end Spencer.Empirical.A269673
