/-
Copyright 2025 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import FormalConjecturesUtil

/-!
# Open questions on irrationality of numbers

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Irrational_number#Open_questions)
- [OAI26a] OpenAI, *Catalan's constant is irrational*. OpenAI Math Release preprint (2026).
  https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/Catalans-constant-is-irrational-September-24-2026/paper.pdf
- [OAI26s] OpenAI, *Schanuel's conjecture*, OpenAI Math Release preprint (December 2026),
  [github.com/openai/math](https://github.com/openai/math).
-/

@[expose] public section

open Real

local notation "e" => exp 1

-- See also corresponding transcendence conjectures
-- in `FormalConjectures.Wikipedia.SchanuelsConjecture`

namespace Irrational

/-- Are $e$ and $\pi$ algebraically independent?

OpenAI claims a proof (December 2026 preprint, not yet refereed) [OAI26s],
with a Lean proof
`OAI.NumberTheory.Transcendence.Exponential.algebraicIndependent_e_pi`
in openai/math (commit 0a7d702).
-/
@[category research open, question, AMS 33]
theorem algebraicIndependent_e_pi :
    AlgebraicIndependent ℚ ![e, π] := by
  sorry

/--
Is $e + \pi$ irrational?

This would follow from OpenAI's December 2026 Lean theorem [OAI26s] (preprint, not yet
refereed)
`OAI.NumberTheory.Transcendence.Exponential.algebraicIndependent_e_add_pi_e_mul_pi`.
A Lean derivation of this exact statement from that theorem is at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/UnconditionalS1.lean.
-/
@[category research open, question, AMS 33]
theorem irrational_e_plus_pi :
    Irrational (e + π) := by
  sorry

/--
Is $e \pi$ irrational?

This would follow from OpenAI's December 2026 Lean theorem [OAI26s] (preprint, not yet
refereed)
`OAI.NumberTheory.Transcendence.Exponential.algebraicIndependent_e_add_pi_e_mul_pi`.
A Lean derivation of this exact statement from that theorem is at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/UnconditionalS1.lean.
-/
@[category research open, question, AMS 33]
theorem irrational_e_times_pi :
    Irrational (e * π) := by
  sorry

/--
Is $e ^ e$ irrational?

This would follow from OpenAI's December 2026 Lean theorem [OAI26s] (preprint, not yet
refereed)
`OAI.NumberTheory.Transcendence.Exponential.transcendental_e_pow_e`.
A Lean derivation of this exact statement from that theorem is at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/UnconditionalS1.lean.
-/
@[category research open, question, AMS 33]
theorem irrational_e_to_e :
    Irrational (e ^ e) := by
  sorry

/--
Is $\pi ^ e$ irrational?

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_pi_pow_e` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor4.lean#L48 (transcendence implies irrationality).
-/
@[category research open, question, AMS 33]
theorem irrational_pi_to_e :
    Irrational (π ^ e) := by
  sorry

/--
Is $\pi ^ \pi$ irrational?

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_pi_pow_pi` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor2.lean#L101 (transcendence implies irrationality).
-/
@[category research open, question, AMS 33]
theorem irrational_pi_to_pi :
    Irrational (π ^ π) := by
  sorry

/--
Is $\ln(\pi)$ irrational?

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_log_pi` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor1.lean#L68 (transcendence implies irrationality).
-/
@[category research open, question, AMS 33]
theorem irrational_ln_pi :
    Irrational (log π) := by
  sorry

/--
Is the Euler-Mascheroni constant $\gamma$ irrational?
-/
@[category research open, question, AMS 33]
theorem irrational_eulerMascheroniConstant :
    Irrational eulerMascheroniConstant := by
  sorry

set_option linter.style.formal_proof_palomar false in
/--
Is the Catalan constant $$G = \sum_{n=0}^∞ (-1)^n / (2n + 1)^2 \approx 0.91596$$ irrational?

This was proved by an internal OpenAI model in September 2026 [OAI26a]; see the linked Lean proof.
-/
@[category research solved, question, AMS 11 33, formal_proof using lean4 at
  "https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/lean/OAI/NumberTheory/Catalan/Results/Conclusions.lean#L11"]
theorem irrational_catalanConstant :
    Irrational catalanConstant := by
  sorry

end Irrational
