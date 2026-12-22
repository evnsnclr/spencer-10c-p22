import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan021

namespace Spencer.Empirical.A269673

theorem price021 : chart.good P021 :=
  Cubic.Price.certify chart q021 (by decide) checkedLeft021 checkedRight021

end Spencer.Empirical.A269673
