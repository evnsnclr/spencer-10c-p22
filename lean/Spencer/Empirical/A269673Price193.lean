import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan193

namespace Spencer.Empirical.A269673

theorem price193 : chart.good P193 :=
  Cubic.Price.certify chart q193 (by decide) checkedLeft193 checkedRight193

end Spencer.Empirical.A269673
