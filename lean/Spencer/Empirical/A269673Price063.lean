import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan063

namespace Spencer.Empirical.A269673

theorem price063 : chart.good P063 :=
  Cubic.Price.certify chart q063 (by decide) checkedLeft063 checkedRight063

end Spencer.Empirical.A269673
