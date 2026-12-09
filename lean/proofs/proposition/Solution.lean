-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.StatisticalMechanics.GlauberNeighbourhoodPassivityRefutation

open D5.S3.StatisticalMechanics.GlauberNeighbourhoodPassivityRefutation

private theorem neighborhoodPassivityTarget_iff : wishpool_target_prop ↔ claim :=
  Iff.rfl

theorem wishpool_disproof : ¬ wishpool_target_prop :=
  fun h => result (neighborhoodPassivityTarget_iff.mp h)
