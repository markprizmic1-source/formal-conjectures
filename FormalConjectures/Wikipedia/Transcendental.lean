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
# Open questions on transcendence of numbers

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Transcendental_number)
- [OAI26s] OpenAI, *Schanuel's conjecture*, OpenAI Math Release preprint (December 2026),
  [github.com/openai/math](https://github.com/openai/math).
-/

@[expose] public section

open Real

namespace Transcendental

/--
$e + \pi$ is transcendental.

This would follow from OpenAI's December 2026 Lean theorem [OAI26s] (preprint, not yet
refereed)
`OAI.NumberTheory.Transcendence.Exponential.algebraicIndependent_e_add_pi_e_mul_pi`.
A Lean derivation of this exact statement from that theorem is at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/UnconditionalS1.lean.
-/
@[category research open, AMS 11 33]
theorem exp_add_pi_transcendental : Transcendental ℚ (exp 1 + π) := by
  sorry

/--
$e\pi$ is transcendental.

This would follow from OpenAI's December 2026 Lean theorem [OAI26s] (preprint, not yet
refereed)
`OAI.NumberTheory.Transcendence.Exponential.algebraicIndependent_e_add_pi_e_mul_pi`.
A Lean derivation of this exact statement from that theorem is at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/UnconditionalS1.lean.
-/
@[category research open, AMS 11 33]
theorem exp_mul_pi_transcendental : Transcendental ℚ (exp 1 * π) := by
  sorry

/--
$e^{\pi^2}$ is transcendental.

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_exp_pi_sq` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor2.lean#L45.
-/
@[category research open, AMS 11 33]
theorem exp_pow_pi_sq_transcendental : Transcendental ℚ (exp (π ^ 2)) := by
  sorry

/--
$e^e$ is transcendental.

OpenAI claims a proof (December 2026 preprint, not yet refereed) [OAI26s],
with a Lean proof
`OAI.NumberTheory.Transcendence.Exponential.exp_exp_transcendental`
in openai/math (commit 0a7d702).
-/
@[category research open, AMS 11 33]
theorem exp_exp_transcendental : Transcendental ℚ (exp (exp 1)) := by
  sorry

/--
$\pi^e$ is transcendental.

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_pi_pow_e` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor4.lean#L48.
-/
@[category research open, AMS 11 33]
theorem pi_pow_exp_transcendental : Transcendental ℚ (π ^ (exp 1)) := by
  sorry

/--
$\pi^{\sqrt{2}}$ is transcendental.

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_pi_pow_sqrt_two` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor3.lean#L26.
-/
@[category research open, AMS 11 33]
theorem pi_pow_sqrt_two_transcendental : Transcendental ℚ (π ^ √2) := by
  sorry

/--
$\pi^{\pi}$ is transcendental.

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_pi_pow_pi` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor2.lean#L101.
-/
@[category research open, AMS 11 33]
theorem pi_pow_pi_transcendental : Transcendental ℚ (π ^ π) := by
  sorry

/--
$\pi^{\pi^{\pi}}$ is transcendental.

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_pi_pow_pi_pow_pi` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor5.lean#L117.
-/
@[category research open, AMS 11 33]
theorem pi_pow_pi_pow_pi_transcendental : Transcendental ℚ (π ^ (π ^ π)) := by
  sorry

/--
$\pi^{\pi^{\pi^\pi}}$ is transcendental.

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_pi_pow_pi_pow_pi_pow_pi` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor5.lean#L121.
-/
@[category research open, AMS 11 33]
theorem pi_pow_pi_pow_pi_pow_pi_transcendental : Transcendental ℚ (π ^ (π ^ (π ^ π))) := by
  sorry

/--
$\pi^{\pi^{\pi^\pi}}$ is not an integer.

This would follow from $\pi^{\pi^{\pi^\pi}}$ being transcendental,
but this formulation is of interest in its own right,
as it could in principle be proven by direct computation.

*Reference:* [YouTube](https://www.youtube.com/watch?v=BdHFLfv-ThQ)

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.pi_tower4_not_integer` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor5.lean#L125.
-/
@[category research open, AMS 11 33]
theorem pi_pow_pi_pow_pi_pow_pi_not_integer : ¬ ∃ (n : ℤ), π ^ π ^ π ^ π = n := by
  sorry

/--
$\log(\pi)$ is transcendental.

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_log_pi` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor1.lean#L68.
-/
@[category research open, AMS 11 33]
theorem rlog_pi_transcendental : Transcendental ℚ (log π) := by
  sorry

/--
$\log(\log(2))$ is transcendental.

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_log_log_two` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor6.lean#L24.
-/
@[category research open, AMS 11 33]
theorem rlog_rlog_two_transcendental : Transcendental ℚ ((2 : ℝ).log.log) := by
  sorry

/--
$\sin(e)$ is transcendental.

This follows from Schanuel's conjecture, for which OpenAI claims a proof (December 2026
preprint, not yet refereed) [OAI26s].
A Lean proof from Schanuel's conjecture (Mathlib only) is
`MarkSchanuel.transcendental_sin_e` at
https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/9c595e7982a638bdac52c3cc55f7c1c601c9b4c5/lean/schanuel_consequences/Mark/Cor3.lean#L56.
-/
@[category research open, AMS 11 33]
theorem sin_exp_transcendental : Transcendental ℚ (Real.sin (exp 1)) := by
  sorry

/--
At least one of $\pi + e$ and $\pi e$ is transcendental.
-/
@[category textbook, AMS 11,
  formal_proof using lean4 at
    "https://github.com/Aegis-Omega/AEGIS-OMEGA/blob/6703489001e7374c5fd963dc5f8e98c34ea567cb/research/formal-conjectures-pilot/ExpTranscendence.lean#L149-L153"]
theorem exp_add_pi_or_exp_add_mul_transcendental :
    Transcendental ℚ (π + rexp 1) ∨ Transcendental ℚ (π * exp 1) := by
  sorry

/--
At least one of the Euler–Mascheroni constant $\gamma$ and the Gompertz constant $\delta$ is
transcendental.

[Ri12] Rivoal, T. (2012). On the arithmetic nature of the values of the gamma function, Euler's
constant, and Gompertz's constant. Michigan Mathematical Journal, 61(2), 239–254.
-/
@[category research solved, AMS 11 33]
theorem transcendental_eulerMascheroniConstant_or_gompertzConstant :
    Transcendental ℚ eulerMascheroniConstant ∨ Transcendental ℚ gompertzConstant := by
  sorry

/--
The Catalan constant $G$ is transcendental.
-/
@[category research open, AMS 11 33]
theorem transcendental_catalanConstant : Transcendental ℚ catalanConstant := by
  sorry

/--
The Gompertz constant $\delta$ is transcendental.
-/
@[category research open, AMS 33]
theorem transcendental_gompertzConstant : Transcendental ℚ gompertzConstant := by
  sorry

/--
$\Gamma(1/2)$ is transcendental.

[Ch84] Chudnovsky, G. (1984). Contributions to the theory of transcendental numbers.
-/
@[category research solved, AMS 33]
theorem transcendental_gamma_one_div_two : Transcendental ℚ (1 / 2 : ℝ).Gamma := by
  sorry

/--
$\Gamma(1/3)$ is transcendental.

[Ch84] Chudnovsky, G. (1984). Contributions to the theory of transcendental numbers.
-/
@[category research solved, AMS 33]
theorem transcendental_gamma_one_div_three : Transcendental ℚ (1 / 3 : ℝ).Gamma := by
  sorry

/--
$\Gamma(1/4)$ is transcendental.

[Ch84] Chudnovsky, G. (1984). Contributions to the theory of transcendental numbers.
-/
@[category research solved, AMS 33]
theorem transcendental_gamma_one_div_four : Transcendental ℚ (1 / 4 : ℝ).Gamma := by
  sorry

/--
$\Gamma(1/6)$ is transcendental.

[Ch84] Chudnovsky, G. (1984). Contributions to the theory of transcendental numbers.
-/
@[category research solved, AMS 33]
theorem transcendental_gamma_one_div_six : Transcendental ℚ (1 / 6 : ℝ).Gamma := by
  sorry

/--
$\Gamma(1/n)$ for `n ≥ 2` is transcendental.
-/
@[category research open, AMS 33]
theorem transcendental_gamma_one_div (n : ℕ) (hn : 2 ≤ n) : Transcendental ℚ (1 / n : ℝ).Gamma := by
  sorry

end Transcendental
