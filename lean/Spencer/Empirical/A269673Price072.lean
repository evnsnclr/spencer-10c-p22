import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan072

namespace Spencer.Empirical.A269673

theorem price072 : chart.good P072 :=
  Cubic.Price.certify chart q072 (by decide) checkedLeft072 checkedRight072

end Spencer.Empirical.A269673
