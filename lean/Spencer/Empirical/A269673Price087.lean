import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan087

namespace Spencer.Empirical.A269673

theorem price087 : chart.good P087 :=
  Cubic.Price.certify chart q087 (by decide) checkedLeft087 checkedRight087

end Spencer.Empirical.A269673
