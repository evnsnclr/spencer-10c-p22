import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan317

namespace Spencer.Empirical.A269673

theorem price317 : chart.good P317 :=
  Cubic.Price.certify chart q317 (by decide) checkedLeft317 checkedRight317

end Spencer.Empirical.A269673
