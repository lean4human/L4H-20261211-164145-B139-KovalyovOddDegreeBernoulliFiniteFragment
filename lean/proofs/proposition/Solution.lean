-- trureturing-ref: 7a57519fc58189dd58b350bf290a13a3607fa92b
import Target
import D5.S3.Analysis.KovalyovOddBernoulli

open D5.S3.Analysis.KovalyovOddBernoulli

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro F field order orderedRing exp positive add strictMono ontoPositive n hn bounds x y z hx hy hz
  let e : FieldExponential F :=
    { exp := exp
      positive := positive
      add := add
      strictMono := strictMono
      ontoPositive := ontoPositive }
  have hDegree : ∀ u : F, truncExp n u ≤ e.exp u :=
    bounds n hn le_rfl
  have hpos : (0 : F) < 1 + x := by linarith only [hx]
  have hExpLog : e.exp (e.log (1 + x) hpos) = 1 + x :=
    (e.ontoPositive (1 + x) hpos).choose_spec
  have hExpZ : e.exp z = 1 + x := hz
  have hLog : e.log (1 + x) hpos = z :=
    e.strictMono.injective (hExpLog.trans hExpZ.symm)
  change truncBinom n y x ≤ e.exp (y * z)
  calc
    truncBinom n y x ≤ e.exp (y * e.log (1 + x) hpos) :=
      (question_5_4 e hn hDegree x y hx hy).1
    e.exp (y * e.log (1 + x) hpos) = e.exp (y * z) :=
      congrArg (fun t : F => e.exp (y * t)) hLog
