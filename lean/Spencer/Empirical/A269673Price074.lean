import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan074

namespace Spencer.Empirical.A269673

theorem price074 : chart.good P074 :=
  Cubic.Price.certify chart q074 (by decide) checkedLeft074 checkedRight074

end Spencer.Empirical.A269673
