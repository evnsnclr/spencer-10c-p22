import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan201

namespace Spencer.Empirical.A269673

theorem price201 : chart.good P201 :=
  Cubic.Price.certify chart q201 (by decide) checkedLeft201 checkedRight201

end Spencer.Empirical.A269673
