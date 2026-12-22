import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan289

namespace Spencer.Empirical.A269673

theorem price289 : chart.good P289 :=
  Cubic.Price.certify chart q289 (by decide) checkedLeft289 checkedRight289

end Spencer.Empirical.A269673
