import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan281

namespace Spencer.Empirical.A269673

theorem price281 : chart.good P281 :=
  Cubic.Price.certify chart q281 (by decide) checkedLeft281 checkedRight281

end Spencer.Empirical.A269673
