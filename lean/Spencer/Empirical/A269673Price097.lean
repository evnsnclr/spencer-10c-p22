import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan097

namespace Spencer.Empirical.A269673

theorem price097 : chart.good P097 :=
  Cubic.Price.certify chart q097 (by decide) checkedLeft097 checkedRight097

end Spencer.Empirical.A269673
