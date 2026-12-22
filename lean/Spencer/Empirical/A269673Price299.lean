import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan299

namespace Spencer.Empirical.A269673

theorem price299 : chart.good P299 :=
  Cubic.Price.certify chart q299 (by decide) checkedLeft299 checkedRight299

end Spencer.Empirical.A269673
