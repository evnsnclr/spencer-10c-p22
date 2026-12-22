import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan139

namespace Spencer.Empirical.A269673

theorem price139 : chart.good P139 :=
  Cubic.Price.certify chart q139 (by decide) checkedLeft139 checkedRight139

end Spencer.Empirical.A269673
