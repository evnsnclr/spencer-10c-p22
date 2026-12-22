import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan013

namespace Spencer.Empirical.A269673

theorem price013 : chart.good P013 :=
  Cubic.Price.certify chart q013 (by decide) checkedLeft013 checkedRight013

end Spencer.Empirical.A269673
