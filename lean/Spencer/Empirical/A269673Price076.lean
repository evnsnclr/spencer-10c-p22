import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan076

namespace Spencer.Empirical.A269673

theorem price076 : chart.good P076 :=
  Cubic.Price.certify chart q076 (by decide) checkedLeft076 checkedRight076

end Spencer.Empirical.A269673
