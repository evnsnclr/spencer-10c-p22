import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan040

namespace Spencer.Empirical.A269673

theorem price040 : chart.good P040 :=
  Cubic.Price.certify chart q040 (by decide) checkedLeft040 checkedRight040

end Spencer.Empirical.A269673
