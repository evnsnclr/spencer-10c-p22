import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan028

namespace Spencer.Empirical.A269673

theorem price028 : chart.good P028 :=
  Cubic.Price.certify chart q028 (by decide) checkedLeft028 checkedRight028

end Spencer.Empirical.A269673
