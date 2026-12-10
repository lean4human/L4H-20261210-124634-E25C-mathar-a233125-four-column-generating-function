-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233125SquareStrip

private theorem hardinA233125_count_eq (n : ℕ) :
    hardinA233125Count n = D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233125SquareStrip.a n := by
  unfold hardinA233125Count D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233125SquareStrip.a
  apply congrArg Finset.card
  apply Finset.ext
  intro A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] <;> exact Iff.rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  simpa only [← hardinA233125_count_eq] using D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233125SquareStrip.result
