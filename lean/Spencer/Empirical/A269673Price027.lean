import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan027

namespace Spencer.Empirical.A269673

theorem price027 : chart.good P027 :=
  Cubic.Price.certify chart q027 (by decide) checkedLeft027 checkedRight027

end Spencer.Empirical.A269673
