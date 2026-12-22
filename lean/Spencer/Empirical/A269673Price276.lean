import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan276

namespace Spencer.Empirical.A269673

theorem price276 : chart.good P276 :=
  Cubic.Price.certify chart q276 (by decide) checkedLeft276 checkedRight276

end Spencer.Empirical.A269673
