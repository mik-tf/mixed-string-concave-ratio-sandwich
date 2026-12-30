module

public import Mathlib

@[expose] public section

/-!
# Endpoint Energy Identity, Green Contact Exclusion, and Compliance Eigenvectors

Formalizes the analytic-algebraic kernels of the mixed-string proof beyond `Core.lean`:
1. `mixed_endpoint_energy_identity`: smooth integration by parts for `ρ(1) d(1) = ∫_0^1 x ρ' d`.
2. `mixed_endpoint_energy_identity_piecewise`: piecewise-`C^1` integration by parts across an
   interior tent apex `a ∈ (0, 1)`, canceling the internal boundary term `a * F a`.
3. `affine_moment_contradiction`: eliminates interior affine extrema from two vanishing moments.
4. `green_contact_none_nonneg`: nonnegative `H` has no interior zero `a ∈ (0, 1)`.
5. `green_contact_maximizer_localization`, `green_contact_no_interior_of_deriv_zero_left`,
   `green_contact_no_interior_of_deriv_zero_right`, and `green_contact_at_most_one_nonpos`:
   complete Green-contact exclusion for maximizers (`H ≤ 0`).
6. `two_mass_compliance_eigenpairs`: exact compliance matrix `C_r = [[r, r], [r, 1]] * diag(1/r, 1)`
   eigenvalue-eigenvector identities `C_r *ᵥ v_± = (1 ± √r) • v_±`.
-/

namespace MixedStringConcaveRatioSandwich

open MeasureTheory Set intervalIntegral Filter Topology

set_option linter.unusedVariables false

private lemma integral_pos_of_continuousOn_pos_Ioo' {f : ℝ → ℝ} {u v : ℝ} (huv : u < v)
    (hf_cont : ContinuousOn f (Icc u v)) (hf_pos : ∀ x ∈ Ioo u v, 0 < f x) :
    0 < ∫ x in u..v, f x := by
  have hf_nonneg : ∀ x ∈ Ioc u v, 0 ≤ f x := by
    intro x hx
    have hx_icc : x ∈ Icc u v := Ioc_subset_Icc_self hx
    have hx_cl : x ∈ closure (Ioo u v) := by
      rw [closure_Ioo huv.ne]
      exact hx_icc
    have : (𝓝[Ioo u v] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp hx_cl
    have hlim : Tendsto f (𝓝[Ioo u v] x) (𝓝 (f x)) :=
      (hf_cont.continuousWithinAt hx_icc).mono Ioo_subset_Icc_self
    exact ge_of_tendsto hlim (eventually_nhdsWithin_of_forall fun y hy => (hf_pos y hy).le)
  have hmid : (u + v) / 2 ∈ Ioo u v := ⟨by linarith, by linarith⟩
  exact integral_pos huv hf_cont hf_nonneg ⟨(u + v) / 2, Ioo_subset_Icc_self hmid, hf_pos _ hmid⟩

/-- Smooth integration by parts for the mixed endpoint energy identity:
if `F(1) = ρ₁ * d₁`, `∫_0^1 F = 0`, and `F' = rpd` on `[0, 1]`, then `ρ₁ * d₁ = ∫_0^1 x * rpd x dx`. -/
theorem mixed_endpoint_energy_identity (F rpd : ℝ → ℝ) (rho1 d1 : ℝ)
    (hF_deriv : ∀ x ∈ uIcc (0:ℝ) 1, HasDerivAt F (rpd x) x)
    (hrpd_cont : ContinuousOn rpd (Icc 0 1))
    (hF_int : ∫ x in (0:ℝ)..1, F x = 0)
    (hF1 : F 1 = rho1 * d1) :
    rho1 * d1 = ∫ x in (0:ℝ)..1, x * rpd x := by
  have hF_cont : ContinuousOn F (uIcc (0:ℝ) 1) := fun x hx =>
    (hF_deriv x hx).continuousAt.continuousWithinAt
  have hG_deriv : ∀ x ∈ uIcc (0:ℝ) 1, HasDerivAt (fun t => t * F t) (F x + x * rpd x) x := by
    intro x hx
    have hm : HasDerivAt (fun t : ℝ => t * F t) (1 * F x + x * rpd x) x :=
      (hasDerivAt_id x).mul (hF_deriv x hx)
    simpa only [one_mul] using hm
  have hF_intable : IntervalIntegrable F volume (0:ℝ) 1 := hF_cont.intervalIntegrable
  have hrpd_uIcc : ContinuousOn rpd (uIcc (0:ℝ) 1) := by
    simpa [uIcc_of_le (zero_le_one' ℝ)] using hrpd_cont
  have hx_rpd_intable : IntervalIntegrable (fun x => x * rpd x) volume (0:ℝ) 1 :=
    (continuousOn_id.mul hrpd_uIcc).intervalIntegrable
  have hsum_intable : IntervalIntegrable (fun x => F x + x * rpd x) volume (0:ℝ) 1 :=
    hF_intable.add hx_rpd_intable
  have hftc := integral_eq_sub_of_hasDerivAt hG_deriv hsum_intable
  rw [intervalIntegral.integral_add hF_intable hx_rpd_intable, hF_int] at hftc
  simp only [one_mul, zero_mul, sub_zero, zero_add] at hftc
  linarith

/-- Piecewise-`C^1` mixed endpoint energy identity across an interior tent apex `a ∈ (0, 1)`:
if `F` is continuous on `[0, 1]`, differentiable with derivative `rpd1` on `(0, a)` and `rpd2` on `(a, 1)`,
with `∫_0^1 F = 0` and `F(1) = ρ₁ * d₁`, then the internal boundary terms `± a * F(a)` cancel and
`ρ₁ * d₁ = ∫_0^a x * rpd1 x dx + ∫_a^1 x * rpd2 x dx`. -/
theorem mixed_endpoint_energy_identity_piecewise (a : ℝ) (ha : 0 < a) (ha1 : a < 1)
    (F rpd1 rpd2 : ℝ → ℝ) (rho1 d1 : ℝ)
    (hF_cont : ContinuousOn F (Icc 0 1))
    (hF_deriv1 : ∀ x ∈ Ioo 0 a, HasDerivAt F (rpd1 x) x)
    (hF_deriv2 : ∀ x ∈ Ioo a 1, HasDerivAt F (rpd2 x) x)
    (hrpd1_cont : ContinuousOn rpd1 (Icc 0 a))
    (hrpd2_cont : ContinuousOn rpd2 (Icc a 1))
    (hF_int : ∫ x in (0:ℝ)..1, F x = 0)
    (hF1 : F 1 = rho1 * d1) :
    rho1 * d1 = (∫ x in (0:ℝ)..a, x * rpd1 x) + (∫ x in a..1, x * rpd2 x) := by
  have hF_cont1 : ContinuousOn F (Icc 0 a) := hF_cont.mono (Icc_subset_Icc le_rfl ha1.le)
  have hF_cont2 : ContinuousOn F (Icc a 1) := hF_cont.mono (Icc_subset_Icc ha.le le_rfl)
  have hG_cont1 : ContinuousOn (fun t => t * F t) (Icc 0 a) := continuousOn_id.mul hF_cont1
  have hG_cont2 : ContinuousOn (fun t => t * F t) (Icc a 1) := continuousOn_id.mul hF_cont2
  have hG_deriv1 : ∀ x ∈ Ioo (0:ℝ) a, HasDerivAt (fun t => t * F t) (F x + x * rpd1 x) x := by
    intro x hx
    have hm : HasDerivAt (fun t : ℝ => t * F t) (1 * F x + x * rpd1 x) x :=
      (hasDerivAt_id x).mul (hF_deriv1 x hx)
    simpa only [one_mul] using hm
  have hG_deriv2 : ∀ x ∈ Ioo a 1, HasDerivAt (fun t => t * F t) (F x + x * rpd2 x) x := by
    intro x hx
    have hm : HasDerivAt (fun t : ℝ => t * F t) (1 * F x + x * rpd2 x) x :=
      (hasDerivAt_id x).mul (hF_deriv2 x hx)
    simpa only [one_mul] using hm
  have hFi1 : IntervalIntegrable F volume (0:ℝ) a := hF_cont1.intervalIntegrable_of_Icc ha.le
  have hFi2 : IntervalIntegrable F volume a 1 := hF_cont2.intervalIntegrable_of_Icc ha1.le
  have hxr1 : IntervalIntegrable (fun x => x * rpd1 x) volume (0:ℝ) a :=
    (continuousOn_id.mul hrpd1_cont).intervalIntegrable_of_Icc ha.le
  have hxr2 : IntervalIntegrable (fun x => x * rpd2 x) volume a 1 :=
    (continuousOn_id.mul hrpd2_cont).intervalIntegrable_of_Icc ha1.le
  have hftc1 := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le ha.le hG_cont1 hG_deriv1 (hFi1.add hxr1)
  have hftc2 := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le ha1.le hG_cont2 hG_deriv2 (hFi2.add hxr2)
  rw [intervalIntegral.integral_add hFi1 hxr1] at hftc1
  rw [intervalIntegral.integral_add hFi2 hxr2] at hftc2
  have hF_split := intervalIntegral.integral_add_adjacent_intervals hFi1 hFi2
  linarith

/-- Eliminating interior affine extrema: on `[0, 1]` with at most one sign change at `p`
(`d < 0` on `(0, p)` and `d > 0` on `(p, 1)`), two vanishing moments `∫_0^1 d = 0` and
`∫_0^1 x d = 0` cannot coexist. -/
theorem affine_moment_contradiction (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (d : ℝ → ℝ)
    (hd_cont : ContinuousOn d (Icc 0 1))
    (hneg : ∀ x ∈ Ioo 0 p, d x < 0)
    (hpos : ∀ x ∈ Ioo p 1, 0 < d x)
    (h0 : ∫ x in (0:ℝ)..1, d x = 0)
    (h1 : ∫ x in (0:ℝ)..1, x * d x = 0) : False := by
  have hint_d : IntervalIntegrable d volume (0:ℝ) 1 :=
    hd_cont.intervalIntegrable_of_Icc (zero_le_one' ℝ)
  have hint_xd : IntervalIntegrable (fun x => x * d x) volume (0:ℝ) 1 :=
    (continuousOn_id.mul hd_cont).intervalIntegrable_of_Icc (zero_le_one' ℝ)
  have hzero : ∫ x in (0:ℝ)..1, (x - p) * d x = 0 := by
    have heq : (fun x => (x - p) * d x) = (fun x => x * d x - p * d x) := by ext x; ring
    rw [heq, intervalIntegral.integral_sub hint_xd (hint_d.const_mul p), h1,
      intervalIntegral.integral_const_mul, h0]
    ring
  have hcont_prod : ContinuousOn (fun x => (x - p) * d x) (Icc 0 1) :=
    (continuousOn_id.sub continuousOn_const).mul hd_cont
  have hp1_int : 0 ≤ ∫ x in p..1, (x - p) * d x := by
    rcases eq_or_lt_of_le hp1 with rfl | hp_lt
    · simp
    · have hcont2 : ContinuousOn (fun x => (x - p) * d x) (Icc p 1) :=
        hcont_prod.mono (Icc_subset_Icc hp0 le_rfl)
      have hpos2 : ∀ x ∈ Ioo p 1, 0 < (x - p) * d x := fun x hx =>
        mul_pos (sub_pos.mpr hx.1) (hpos x hx)
      exact (integral_pos_of_continuousOn_pos_Ioo' hp_lt hcont2 hpos2).le
  have hi0p : IntervalIntegrable (fun x => (x - p) * d x) volume (0:ℝ) p :=
    (hcont_prod.mono (Icc_subset_Icc le_rfl hp1)).intervalIntegrable_of_Icc hp0
  have hip1 : IntervalIntegrable (fun x => (x - p) * d x) volume p 1 :=
    (hcont_prod.mono (Icc_subset_Icc hp0 le_rfl)).intervalIntegrable_of_Icc hp1
  have hsplit := intervalIntegral.integral_add_adjacent_intervals hi0p hip1
  rcases lt_or_ge 0 p with hp_pos | hp_nonpos
  · have hcont1 : ContinuousOn (fun x => (x - p) * d x) (Icc 0 p) :=
      hcont_prod.mono (Icc_subset_Icc le_rfl hp1)
    have hpos1 : ∀ x ∈ Ioo 0 p, 0 < (x - p) * d x := fun x hx =>
      mul_pos_of_neg_of_neg (sub_neg.mpr hx.2) (hneg x hx)
    have hs1 := integral_pos_of_continuousOn_pos_Ioo' hp_pos hcont1 hpos1
    linarith
  · have hp0' : p = 0 := le_antisymm hp_nonpos hp0
    subst hp0'
    have hs2 := integral_pos_of_continuousOn_pos_Ioo' (zero_lt_one' ℝ) hcont_prod
      (fun x hx => mul_pos (sub_pos.mpr hx.1) (hpos x hx))
    linarith

/-- Green-function contact exclusion for minimizers (`H ≥ 0` on `[0, 1]`, `H(0) = H(1) = 0`):
under strict convexity on `[0, p]` and `[q, 1]` and strict concavity on `[p, q]`,
`H` has no interior zero `a ∈ (0, 1)`. -/
theorem green_contact_none_nonneg (p q a : ℝ) (hp : 0 ≤ p) (hpq : p ≤ q) (hq : q ≤ 1)
    (ha : 0 < a) (ha1 : a < 1) (H : ℝ → ℝ)
    (hH0 : H 0 = 0) (hH1 : H 1 = 0) (hH_nonneg : ∀ x ∈ Icc 0 1, 0 ≤ H x)
    (hconv1 : StrictConvexOn ℝ (Icc 0 p) H)
    (hconc  : StrictConcaveOn ℝ (Icc p q) H)
    (hconv2 : StrictConvexOn ℝ (Icc q 1) H)
    (hHa : H a = 0) : False := by
  by_cases hap : a ≤ p
  · have h0_mem : (0:ℝ) ∈ Icc 0 p := ⟨le_rfl, hp⟩
    have ha_mem : a ∈ Icc 0 p := ⟨ha.le, hap⟩
    have hsc := hconv1.2 h0_mem ha_mem ha.ne (by norm_num : (0:ℝ) < 1 / 2)
      (by norm_num : (0:ℝ) < 1 / 2) (by norm_num)
    simp only [smul_eq_mul] at hsc
    have hmid_val : (1 / 2 : ℝ) * 0 + (1 / 2 : ℝ) * a = a / 2 := by ring
    rw [hmid_val, hH0, hHa] at hsc
    have hge := hH_nonneg (a / 2) ⟨by linarith, by linarith⟩
    linarith
  · push Not at hap
    by_cases hqa : q ≤ a
    · have h0_mem : a ∈ Icc q 1 := ⟨hqa, ha1.le⟩
      have h1_mem : (1:ℝ) ∈ Icc q 1 := ⟨hq, le_rfl⟩
      have hsc := hconv2.2 h0_mem h1_mem ha1.ne (by norm_num : (0:ℝ) < 1 / 2)
        (by norm_num : (0:ℝ) < 1 / 2) (by norm_num)
      simp only [smul_eq_mul] at hsc
      have hmid_val : (1 / 2 : ℝ) * a + (1 / 2 : ℝ) * 1 = (a + 1) / 2 := by ring
      rw [hmid_val, hHa, hH1] at hsc
      have hge := hH_nonneg ((a + 1) / 2) ⟨by linarith, by linarith⟩
      linarith
    · push Not at hqa
      have hp_mem : p ∈ Icc p q := ⟨le_rfl, hpq⟩
      have hq_mem : q ∈ Icc p q := ⟨hpq, le_rfl⟩
      have hqp_pos : 0 < q - p := sub_pos.mpr (lt_trans hap hqa)
      have ht1 : 0 < (q - a) / (q - p) := div_pos (sub_pos.mpr hqa) hqp_pos
      have ht2 : 0 < (a - p) / (q - p) := div_pos (sub_pos.mpr hap) hqp_pos
      have htsum : (q - a) / (q - p) + (a - p) / (q - p) = 1 := by
        field_simp [hqp_pos.ne']; ring
      have hsc := hconc.2 hp_mem hq_mem (lt_trans hap hqa).ne ht1 ht2 htsum
      simp only [smul_eq_mul] at hsc
      have ha_comb : (q - a) / (q - p) * p + (a - p) / (q - p) * q = a := by
        field_simp [hqp_pos.ne']; ring
      rw [ha_comb, hHa] at hsc
      have hHp := hH_nonneg p ⟨hp, le_trans hpq hq⟩
      have hHq := hH_nonneg q ⟨le_trans hp hpq, hq⟩
      have hcomb_nonneg : 0 ≤ (q - a) / (q - p) * H p + (a - p) / (q - p) * H q :=
        add_nonneg (mul_nonneg ht1.le hHp) (mul_nonneg ht2.le hHq)
      linarith

/-- Maximizer localization: if `H ≤ 0` on `[0, 1]`, `H(0) = H(1) = 0`, and `H'` is strictly
increasing on `[0, p]` and `[q, 1]`, then any interior zero `a ∈ (0, 1)` of `H` lies strictly
inside `(p, q)`. -/
theorem green_contact_maximizer_localization (p q a : ℝ) (hp : 0 ≤ p) (hpq : p ≤ q) (hq : q ≤ 1)
    (ha : 0 < a) (ha1 : a < 1) (H H' : ℝ → ℝ)
    (hH0 : H 0 = 0) (hH1 : H 1 = 0) (hH_nonpos : ∀ x ∈ Icc 0 1, H x ≤ 0)
    (hH_cont : ContinuousOn H (Icc 0 1))
    (hH_deriv : ∀ x ∈ Ioo 0 1, HasDerivAt H (H' x) x)
    (hmono1 : StrictMonoOn H' (Icc 0 p))
    (hmono2 : StrictMonoOn H' (Icc q 1))
    (hHa : H a = 0) : p < a ∧ a < q := by
  have hmax : IsLocalMax H a := by
    have hmem : Icc (0:ℝ) 1 ∈ 𝓝 a := Icc_mem_nhds ha ha1
    exact Filter.Eventually.mono hmem fun x hx => by
      have := hH_nonpos x hx
      linarith
  have hHa' : H' a = 0 := hmax.hasDerivAt_eq_zero (hH_deriv a ⟨ha, ha1⟩)
  constructor
  · by_contra hle
    push Not at hle
    have hcont0a : ContinuousOn H (Icc 0 a) := hH_cont.mono (Icc_subset_Icc le_rfl ha1.le)
    have hderiv0a : ∀ x ∈ Ioo 0 a, HasDerivAt H (H' x) x := fun x hx =>
      hH_deriv x ⟨hx.1, lt_trans hx.2 ha1⟩
    obtain ⟨ξ, hξ, hξ0⟩ := exists_hasDerivAt_eq_zero ha hcont0a (by rw [hH0, hHa]) hderiv0a
    have hlt := hmono1 ⟨hξ.1.le, le_trans hξ.2.le hle⟩ ⟨ha.le, hle⟩ hξ.2
    linarith
  · by_contra hle
    push Not at hle
    have hconta1 : ContinuousOn H (Icc a 1) := hH_cont.mono (Icc_subset_Icc ha.le le_rfl)
    have hderiva1 : ∀ x ∈ Ioo a 1, HasDerivAt H (H' x) x := fun x hx =>
      hH_deriv x ⟨lt_trans ha hx.1, hx.2⟩
    obtain ⟨ξ, hξ, hξ0⟩ := exists_hasDerivAt_eq_zero ha1 hconta1 (by rw [hHa, hH1]) hderiva1
    have hlt := hmono2 ⟨hle, ha1.le⟩ ⟨le_trans hle hξ.1.le, hξ.2.le⟩ hξ.1
    linarith

/-- Endpoint-slope exclusion at `0`: if `H ≤ 0`, `H(0) = 0`, `H'` is strictly increasing on `[0, p]`,
and `H` is strictly concave on `[p, q]`, then `H'(0) = 0` forbids any interior zero `a ∈ (0, q)`. -/
theorem green_contact_no_interior_of_deriv_zero_left (p q a : ℝ) (hp : 0 ≤ p) (hpq : p ≤ q)
    (hq : q ≤ 1) (ha : 0 < a) (haq : a < q) (H H' : ℝ → ℝ)
    (hH0 : H 0 = 0) (hH_nonpos : ∀ x ∈ Icc 0 1, H x ≤ 0)
    (hH_cont : ContinuousOn H (Icc 0 1))
    (hH_deriv : ∀ x ∈ Ioo 0 p, HasDerivAt H (H' x) x)
    (hmono1 : StrictMonoOn H' (Icc 0 p))
    (hconc : StrictConcaveOn ℝ (Icc p q) H)
    (hH'0 : H' 0 = 0) (hHa : H a = 0) : False := by
  by_cases hp_pos : 0 < p
  · have hcont0p : ContinuousOn H (Icc 0 p) := hH_cont.mono (Icc_subset_Icc le_rfl (le_trans hpq hq))
    have hmvt := exists_hasDerivAt_eq_slope H H' hp_pos hcont0p hH_deriv
    obtain ⟨ξ, hξ, hξeq⟩ := hmvt
    have hlt := hmono1 ⟨le_rfl, hp⟩ ⟨hξ.1.le, hξ.2.le⟩ hξ.1
    rw [hH'0] at hlt
    have hHp : H p ≤ 0 := hH_nonpos p ⟨hp, le_trans hpq hq⟩
    simp only [hH0, sub_zero] at hξeq
    have hneg : H p / p ≤ 0 := div_nonpos_of_nonpos_of_nonneg hHp hp_pos.le
    linarith
  · have hp0 : p = 0 := le_antisymm (not_lt.mp hp_pos) hp
    subst hp0
    have hsc := hconc.2 ⟨le_rfl, le_trans ha.le haq.le⟩ ⟨ha.le, haq.le⟩ ha.ne
      (by norm_num : (0:ℝ) < 1 / 2) (by norm_num : (0:ℝ) < 1 / 2) (by norm_num)
    simp only [smul_eq_mul] at hsc
    have hmid_val : (1 / 2 : ℝ) * 0 + (1 / 2 : ℝ) * a = a / 2 := by ring
    rw [hmid_val, hH0, hHa] at hsc
    have hle := hH_nonpos (a / 2) ⟨by linarith, by linarith [le_trans haq.le hq]⟩
    linarith

/-- Endpoint-slope exclusion at `1`: symmetric to `green_contact_no_interior_of_deriv_zero_left`. -/
theorem green_contact_no_interior_of_deriv_zero_right (p q a : ℝ) (hp : 0 ≤ p) (hpq : p ≤ q)
    (hq : q ≤ 1) (hpa : p < a) (ha1 : a < 1) (H H' : ℝ → ℝ)
    (hH1 : H 1 = 0) (hH_nonpos : ∀ x ∈ Icc 0 1, H x ≤ 0)
    (hH_cont : ContinuousOn H (Icc 0 1))
    (hH_deriv : ∀ x ∈ Ioo q 1, HasDerivAt H (H' x) x)
    (hmono2 : StrictMonoOn H' (Icc q 1))
    (hconc : StrictConcaveOn ℝ (Icc p q) H)
    (hH'1 : H' 1 = 0) (hHa : H a = 0) : False := by
  by_cases hq_lt : q < 1
  · have hcontq1 : ContinuousOn H (Icc q 1) := hH_cont.mono (Icc_subset_Icc (le_trans hp hpq) le_rfl)
    obtain ⟨ξ, hξ, hξeq⟩ := exists_hasDerivAt_eq_slope H H' hq_lt hcontq1 hH_deriv
    have hlt := hmono2 ⟨hξ.1.le, hξ.2.le⟩ ⟨hq, le_rfl⟩ hξ.2
    rw [hH'1] at hlt
    have hHq : H q ≤ 0 := hH_nonpos q ⟨le_trans hp hpq, hq⟩
    rw [hH1, zero_sub] at hξeq
    have hpos_slope : 0 ≤ -H q / (1 - q) := div_nonneg (neg_nonneg.mpr hHq) (sub_pos.mpr hq_lt).le
    linarith
  · have hq1 : q = 1 := le_antisymm hq (not_lt.mp hq_lt)
    subst hq1
    have hsc := hconc.2 ⟨hpa.le, ha1.le⟩ ⟨le_trans hpa.le ha1.le, le_rfl⟩ ha1.ne
      (by norm_num : (0:ℝ) < 1 / 2) (by norm_num : (0:ℝ) < 1 / 2) (by norm_num)
    simp only [smul_eq_mul] at hsc
    have hmid_val : (1 / 2 : ℝ) * a + (1 / 2 : ℝ) * 1 = (a + 1) / 2 := by ring
    rw [hmid_val, hHa, hH1] at hsc
    have hle := hH_nonpos ((a + 1) / 2) ⟨by linarith, by linarith⟩
    linarith

/-- Green-function contact exclusion for maximizers (`H ≤ 0` on `[0, 1]`):
on the strictly concave middle `[p, q]`, `H` cannot have two distinct interior zeros. -/
theorem green_contact_at_most_one_nonpos (p q a1 a2 : ℝ)
    (hp : 0 ≤ p) (hpq : p ≤ q) (hq : q ≤ 1)
    (ha1 : p ≤ a1) (ha12 : a1 < a2) (ha2 : a2 ≤ q)
    (H : ℝ → ℝ) (hH_nonpos : ∀ x ∈ Icc 0 1, H x ≤ 0)
    (hconc : StrictConcaveOn ℝ (Icc p q) H)
    (hHa1 : H a1 = 0) (hHa2 : H a2 = 0) : False := by
  have ha1_mem : a1 ∈ Icc p q := ⟨ha1, le_trans ha12.le ha2⟩
  have ha2_mem : a2 ∈ Icc p q := ⟨le_trans ha1 ha12.le, ha2⟩
  have hsc := hconc.2 ha1_mem ha2_mem ha12.ne (by norm_num : (0:ℝ) < 1 / 2)
    (by norm_num : (0:ℝ) < 1 / 2) (by norm_num)
  simp only [smul_eq_mul] at hsc
  rw [hHa1, hHa2] at hsc
  have hmid_mem : (1 / 2 : ℝ) * a1 + (1 / 2 : ℝ) * a2 ∈ Icc 0 1 := by
    constructor <;> linarith
  have hle := hH_nonpos ((1 / 2 : ℝ) * a1 + (1 / 2 : ℝ) * a2) hmid_mem
  linarith

/-- Two-mass compliance matrix `C_r = !![r, r; r, 1] * !![1/r, 0; 0, 1] = !![1, r; 1, 1]`
satisfies exact eigenpair equations `C_r *ᵥ ![±√r, 1] = (1 ± √r) • ![±√r, 1]` with positive eigenvalues. -/
theorem two_mass_compliance_eigenpairs (r : ℝ) (hr : 0 < r) (hr1 : r < 1) :
    let G : Matrix (Fin 2) (Fin 2) ℝ := !![r, r; r, 1]
    let W : Matrix (Fin 2) (Fin 2) ℝ := !![1 / r, 0; 0, 1]
    let C : Matrix (Fin 2) (Fin 2) ℝ := G * W
    let mu1 : ℝ := 1 + Real.sqrt r
    let mu2 : ℝ := 1 - Real.sqrt r
    let v1 : Fin 2 → ℝ := ![Real.sqrt r, 1]
    let v2 : Fin 2 → ℝ := ![-Real.sqrt r, 1]
    C = !![1, r; 1, 1] ∧ mu1 > 0 ∧ mu2 > 0 ∧
      Matrix.mulVec C v1 = mu1 • v1 ∧ Matrix.mulVec C v2 = mu2 • v2 := by
  intro G W C mu1 mu2 v1 v2
  have hsq : Real.sqrt r * Real.sqrt r = r := Real.mul_self_sqrt hr.le
  have hlt : Real.sqrt r < 1 := by
    rw [Real.sqrt_lt' (by norm_num)]
    linarith
  have hC : C = !![1, r; 1, 1] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [C, G, W, hr.ne']
  refine ⟨hC, by positivity, sub_pos.mpr hlt, ?_, ?_⟩
  · ext i
    fin_cases i <;> simp [hC, v1, mu1, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> nlinarith [hsq]
  · ext i
    fin_cases i <;> simp [hC, v2, mu2, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> nlinarith [hsq]

end MixedStringConcaveRatioSandwich
