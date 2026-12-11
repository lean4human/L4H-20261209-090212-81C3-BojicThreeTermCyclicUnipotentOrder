-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.BojicThreeTerm

theorem wishpool_solution : wishpool_target_prop := by
  intro q m a b c f hq ha hb hc hab hac hbc hmonic hirred hf hunit
  exact D5.S3.StatisticalMechanics.CellularAutomata.BojicThreeTerm.piecewise_trinomial_interface
    hq ha hb hc hab hac hbc hmonic hirred hf hunit
