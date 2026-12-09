-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Geometry.KozakiKakeiConjecture13

theorem wishpool_solution : wishpool_target_prop := by
  intro m hm hm3 σ
  change D5.S3.Geometry.KozakiKakei.Allowable hm σ ↔
    D5.S3.Geometry.KozakiKakei.Dihedral σ
  exact D5.S3.Geometry.KozakiKakei.conjecture_13 hm hm3 σ
