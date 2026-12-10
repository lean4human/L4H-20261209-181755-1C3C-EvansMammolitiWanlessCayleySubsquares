-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.CayleyTables.EvansMammolitiWanless

theorem wishpool_solution : wishpool_target_prop := by
  intro G groupG decEqG X Y hrows hcolumns
  simpa only [EvansMammolitiWanless.IsCayleySubsquare] using
    (EvansMammolitiWanless.conjecture_4_1 X Y hrows hcolumns)
