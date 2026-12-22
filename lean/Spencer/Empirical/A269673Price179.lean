import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan179

namespace Spencer.Empirical.A269673

theorem price179 : chart.good P179 :=
  Cubic.Price.certify chart q179 (by decide) checkedLeft179 checkedRight179

end Spencer.Empirical.A269673
