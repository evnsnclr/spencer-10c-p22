import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan079

namespace Spencer.Empirical.A269673

theorem price079 : chart.good P079 :=
  Cubic.Price.certify chart q079 (by decide) checkedLeft079 checkedRight079

end Spencer.Empirical.A269673
