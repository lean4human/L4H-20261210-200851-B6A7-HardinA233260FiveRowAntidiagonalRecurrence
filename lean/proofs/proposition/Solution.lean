-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233260Literal

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233260_count_eq (n : ℕ) :
    HardinA233260Target.count n = HardinA233260Literal.a n := by
  unfold HardinA233260Target.count HardinA233260Literal.a
  refine congrArg Finset.card (Finset.ext fun A => ?_)
  simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using
    (Iff.rfl : HardinA233260Target.legal A ↔ HardinA233260Literal.Legal A)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n hn
  simpa only [hardinA233260_count_eq] using HardinA233260Literal.result n hn
