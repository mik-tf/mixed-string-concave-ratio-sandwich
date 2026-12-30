# Mixed String Concave Ratio Sandwich - Lean 4 Formalization

This Lean 4 + Mathlib (`v4.36.0`) formalization verifies the algebraic, integral, moment-obstruction, piecewise energy-identity, Green-contact, and compliance-eigenpair kernels of the mixed Dirichlet-Neumann vibrating string ratio sandwich, alongside the compact statement-audit file `Challenge.lean`.

## Module Structure

- `Challenge.lean` (30 lines): compact statement-only interface declaring `tent_energy_forces_M_zero`, `mixed_tent_moment_obstruction`, and `affine_endpoint_order` with `sorry` placeholders, audited against `Core.lean` via `lean-challenge-check`.
- `MixedStringConcaveRatioSandwich/Core.lean` (4 public theorems, zero `sorry`):
  - `tent_energy_forces_M_zero`: eliminates `M = ∫_a^1 d` from `(1 - a) * L + a * (R - M) = 0` when `L = R = 0` and `0 < a`.
  - `mixed_tent_moment_obstruction`: proves the `(-, +, -)` sign-pattern moment contradiction on `[0, 1]` across all orderings of `a, p, q`.
  - `affine_endpoint_order_eq` and `affine_endpoint_order`: exact Fundamental Theorem of Calculus evaluation `∫_0^1 x (cos(3πx) - cos(πx)) dx = 16 / (9π²) > 0`.
- `MixedStringConcaveRatioSandwich/EnergyAndGreen.lean` (9 public theorems, zero `sorry`):
  - `mixed_endpoint_energy_identity`: smooth integration-by-parts proof of `ρ(1) d(1) = ∫_0^1 x ρ' d`.
  - `mixed_endpoint_energy_identity_piecewise`: piecewise-`C^1` integration by parts across an interior tent apex `a ∈ (0, 1)`, canceling the internal boundary term `a * F(a)`.
  - `affine_moment_contradiction`: eliminates interior affine extrema from two vanishing moments under a single crossing.
  - `green_contact_none_nonneg`: proves nonnegative `H` has no interior zero `a ∈ (0, 1)`.
  - `green_contact_maximizer_localization`, `green_contact_no_interior_of_deriv_zero_left`, `green_contact_no_interior_of_deriv_zero_right`, and `green_contact_at_most_one_nonpos`: full Green-contact exclusion for maximizers (`H ≤ 0`).
  - `two_mass_compliance_eigenpairs`: verifies `C_r = !![r, r; r, 1] * !![1/r, 0; 0, 1] = !![1, r; 1, 1]` and explicit positive eigenpairs `C_r *ᵥ ![±√r, 1] = (1 ± √r) • ![±√r, 1]`.
- `AxiomsCheck.lean`: `#print axioms` audit across all 13 public theorem declarations in the compiled proof modules verifying strictly `[propext, Classical.choice, Quot.sound]`.

## Building and Auditing

```bash
lake build
lake env lean AxiomsCheck.lean
lake env leanchecker MixedStringConcaveRatioSandwich.Core
lake env leanchecker MixedStringConcaveRatioSandwich.EnergyAndGreen
```
