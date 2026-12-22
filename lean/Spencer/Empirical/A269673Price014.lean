import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan014

namespace Spencer.Empirical.A269673

theorem price014 : chart.good P014 :=
  Cubic.Price.certify chart q014 (by decide) checkedLeft014 checkedRight014

end Spencer.Empirical.A269673
