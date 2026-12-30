module

public import MixedStringConcaveRatioSandwich.Core
public import MixedStringConcaveRatioSandwich.EnergyAndGreen

/-!
# Axiom Audit for Mixed String Concave Ratio Sandwich

Verifies that all exported theorems in `Core.lean` and `EnergyAndGreen.lean`
depend only on the three standard Lean 4 axioms `[propext, Classical.choice, Quot.sound]`.
-/

#print axioms tent_energy_forces_M_zero
#print axioms mixed_tent_moment_obstruction
#print axioms affine_endpoint_order_eq
#print axioms affine_endpoint_order
#print axioms MixedStringConcaveRatioSandwich.mixed_endpoint_energy_identity
#print axioms MixedStringConcaveRatioSandwich.mixed_endpoint_energy_identity_piecewise
#print axioms MixedStringConcaveRatioSandwich.affine_moment_contradiction
#print axioms MixedStringConcaveRatioSandwich.green_contact_none_nonneg
#print axioms MixedStringConcaveRatioSandwich.green_contact_maximizer_localization
#print axioms MixedStringConcaveRatioSandwich.green_contact_no_interior_of_deriv_zero_left
#print axioms MixedStringConcaveRatioSandwich.green_contact_no_interior_of_deriv_zero_right
#print axioms MixedStringConcaveRatioSandwich.green_contact_at_most_one_nonpos
#print axioms MixedStringConcaveRatioSandwich.two_mass_compliance_eigenpairs
