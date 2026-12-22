import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan008

namespace Spencer.Empirical.A269673

theorem price008 : chart.good P008 :=
  Cubic.Price.certify chart q008 (by decide) checkedLeft008 checkedRight008

end Spencer.Empirical.A269673
