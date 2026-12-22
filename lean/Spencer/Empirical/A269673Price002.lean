import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan002

namespace Spencer.Empirical.A269673

theorem price002 : chart.good P002 :=
  Cubic.Price.certify chart q002 (by decide) checkedLeft002 checkedRight002

end Spencer.Empirical.A269673
