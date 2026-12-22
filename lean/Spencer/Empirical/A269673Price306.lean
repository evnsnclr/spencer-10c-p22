import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan306

namespace Spencer.Empirical.A269673

theorem price306 : chart.good P306 :=
  Cubic.Price.certify chart q306 (by decide) checkedLeft306 checkedRight306

end Spencer.Empirical.A269673
