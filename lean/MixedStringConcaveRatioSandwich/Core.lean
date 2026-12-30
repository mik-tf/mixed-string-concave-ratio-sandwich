module

public import Mathlib

@[expose] public section

/-!
# Core Challenge Theorems for Mixed String Concave Ratio Sandwich

Proves the three core theorems declared in `Challenge.lean`:
1. `tent_energy_forces_M_zero`
2. `mixed_tent_moment_obstruction`
3. `affine_endpoint_order` (with exact value `16 / (9 * π^2)`)
-/

open MeasureTheory Set intervalIntegral Filter Topology

set_option linter.unusedVariables false

/-- Energy-moment algebraic elimination at an interior stationary tent:
`(1 - a) * L + a * (R - M) = 0` with `L = 0`, `R = 0`, and `0 < a` forces `M = 0`. -/
theorem tent_energy_forces_M_zero (a L R M : ℝ) (ha : 0 < a) (ha1 : a < 1)
    (hL : L = 0) (hR : R = 0) (hE : (1 - a) * L + a * (R - M) = 0) : M = 0 := by
  subst hL hR
  have hM : a * M = 0 := by linarith
  exact (mul_eq_zero.mp hM).resolve_left ha.ne'

private lemma integral_pos_of_continuousOn_pos_Ioo {f : ℝ → ℝ} {u v : ℝ} (huv : u < v)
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

private lemma integral_neg_of_continuousOn_neg_Ioo {f : ℝ → ℝ} {u v : ℝ} (huv : u < v)
    (hf_cont : ContinuousOn f (Icc u v)) (hf_neg : ∀ x ∈ Ioo u v, f x < 0) :
    ∫ x in u..v, f x < 0 := by
  have hpos : 0 < ∫ x in u..v, -f x :=
    integral_pos_of_continuousOn_pos_Ioo huv hf_cont.neg (fun x hx => neg_pos.mpr (hf_neg x hx))
  rw [intervalIntegral.integral_neg] at hpos
  linarith

private lemma integral_nonpos_of_continuousOn_neg_Ioo {f : ℝ → ℝ} {u v : ℝ} (huv : u ≤ v)
    (hf_cont : ContinuousOn f (Icc u v)) (hf_neg : ∀ x ∈ Ioo u v, f x < 0) :
    ∫ x in u..v, f x ≤ 0 := by
  rcases eq_or_lt_of_le huv with rfl | hlt
  · simp
  · exact (integral_neg_of_continuousOn_neg_Ioo hlt hf_cont hf_neg).le

/-- Positive-middle `(-, +, -)` sign-pattern obstruction on `[0, 1]` for continuous `d`:
`∫_0^a x d = 0`, `∫_a^1 d = 0`, and `∫_a^1 (1 - x) d = 0` cannot coexist for `0 < a < 1`. -/
theorem mixed_tent_moment_obstruction (a p q : ℝ) (ha : 0 < a) (ha1 : a < 1)
    (hp : 0 ≤ p) (hpq : p ≤ q) (hq : q ≤ 1) (d : ℝ → ℝ)
    (hd_cont : ContinuousOn d (Set.Icc 0 1))
    (hneg1 : ∀ x ∈ Set.Ioo 0 p, d x < 0)
    (hpos  : ∀ x ∈ Set.Ioo p q, 0 < d x)
    (hneg2 : ∀ x ∈ Set.Ioo q 1, d x < 0)
    (hL : ∫ x in (0:ℝ)..a, x * d x = 0)
    (hM : ∫ x in a..1, d x = 0)
    (hR : ∫ x in a..1, (1 - x) * d x = 0) : False := by
  by_cases hle_p : a ≤ p
  · have hcont_xd : ContinuousOn (fun x => x * d x) (Icc 0 a) :=
      continuousOn_id.mul (hd_cont.mono (Icc_subset_Icc le_rfl ha1.le))
    have hneg_xd : ∀ x ∈ Ioo 0 a, x * d x < 0 := fun x hx =>
      mul_neg_of_pos_of_neg hx.1 (hneg1 x ⟨hx.1, lt_of_lt_of_le hx.2 hle_p⟩)
    have hlt := integral_neg_of_continuousOn_neg_Ioo ha hcont_xd hneg_xd
    linarith
  · push Not at hle_p
    by_cases hq_le : q ≤ a
    · have hcont_d : ContinuousOn d (Icc a 1) :=
        hd_cont.mono (Icc_subset_Icc ha.le le_rfl)
      have hneg_d : ∀ x ∈ Ioo a 1, d x < 0 := fun x hx =>
        hneg2 x ⟨lt_of_le_of_lt hq_le hx.1, hx.2⟩
      have hlt := integral_neg_of_continuousOn_neg_Ioo ha1 hcont_d hneg_d
      linarith
    · push Not at hq_le
      have hint_d : IntervalIntegrable d volume a 1 :=
        (hd_cont.mono (Icc_subset_Icc ha.le le_rfl)).intervalIntegrable_of_Icc ha1.le
      have hint_1xd : IntervalIntegrable (fun x => (1 - x) * d x) volume a 1 :=
        ((continuousOn_const.sub continuousOn_id).mul
          (hd_cont.mono (Icc_subset_Icc ha.le le_rfl))).intervalIntegrable_of_Icc ha1.le
      have h_lin : ∫ x in a..1, (x - q) * d x = 0 := by
        have heq : (fun x => (x - q) * d x) = (fun x => (1 - q) * d x - (1 - x) * d x) := by
          ext x; ring
        rw [heq, intervalIntegral.integral_sub (hint_d.const_mul (1 - q)) hint_1xd,
          intervalIntegral.integral_const_mul, hM, hR]
        ring
      have hcont_aq : ContinuousOn (fun x => (x - q) * d x) (Icc a q) :=
        (continuousOn_id.sub continuousOn_const).mul (hd_cont.mono (Icc_subset_Icc ha.le hq))
      have hneg_aq : ∀ x ∈ Ioo a q, (x - q) * d x < 0 := fun x hx =>
        mul_neg_of_neg_of_pos (sub_neg.mpr hx.2) (hpos x ⟨lt_trans hle_p hx.1, hx.2⟩)
      have h1 : ∫ x in a..q, (x - q) * d x < 0 :=
        integral_neg_of_continuousOn_neg_Ioo hq_le hcont_aq hneg_aq
      have hcont_q1 : ContinuousOn (fun x => (x - q) * d x) (Icc q 1) :=
        (continuousOn_id.sub continuousOn_const).mul
          (hd_cont.mono (Icc_subset_Icc (le_trans hp hpq) le_rfl))
      have hneg_q1 : ∀ x ∈ Ioo q 1, (x - q) * d x < 0 := fun x hx =>
        mul_neg_of_pos_of_neg (sub_pos.mpr hx.1) (hneg2 x hx)
      have h2 : ∫ x in q..1, (x - q) * d x ≤ 0 :=
        integral_nonpos_of_continuousOn_neg_Ioo hq hcont_q1 hneg_q1
      have hiaq : IntervalIntegrable (fun x => (x - q) * d x) volume a q :=
        hcont_aq.intervalIntegrable_of_Icc hq_le.le
      have hiq1 : IntervalIntegrable (fun x => (x - q) * d x) volume q 1 :=
        hcont_q1.intervalIntegrable_of_Icc hq
      have hsplit := intervalIntegral.integral_add_adjacent_intervals hiaq hiq1
      linarith

private lemma integral_x_cos_mul (k : ℝ) (hk : k ≠ 0) :
    ∫ x in (0:ℝ)..1, x * Real.cos (k * x) =
      (1 * Real.sin k / k + Real.cos k / k ^ 2) - (0 * Real.sin 0 / k + Real.cos 0 / k ^ 2) := by
  let F : ℝ → ℝ := fun x => x * Real.sin (k * x) / k + Real.cos (k * x) / k ^ 2
  have hderiv : ∀ x ∈ uIcc (0:ℝ) 1, HasDerivAt F (x * Real.cos (k * x)) x := by
    intro x _
    have hk_mul : HasDerivAt (fun t : ℝ => k * t) k x := by
      simpa using (hasDerivAt_id x).const_mul k
    have h1 : HasDerivAt (fun t : ℝ => t * Real.sin (k * t))
        (1 * Real.sin (k * x) + x * (Real.cos (k * x) * k)) x :=
      (hasDerivAt_id x).mul hk_mul.sin
    have h1d : HasDerivAt (fun t : ℝ => t * Real.sin (k * t) / k)
        ((1 * Real.sin (k * x) + x * (Real.cos (k * x) * k)) / k) x := h1.div_const k
    have h2 : HasDerivAt (fun t : ℝ => Real.cos (k * t) / k ^ 2)
        ((-Real.sin (k * x) * k) / k ^ 2) x :=
      hk_mul.cos.div_const (k ^ 2)
    have hsum := h1d.add h2
    convert hsum using 1
    field_simp [hk]
    ring
  have hcont : ContinuousOn (fun x : ℝ => x * Real.cos (k * x)) (uIcc (0:ℝ) 1) :=
    (continuous_id.mul (Real.continuous_cos.comp (continuous_const.mul continuous_id))).continuousOn
  have hint : IntervalIntegrable (fun x : ℝ => x * Real.cos (k * x)) volume (0:ℝ) 1 :=
    hcont.intervalIntegrable
  simpa [F] using integral_eq_sub_of_hasDerivAt hderiv hint

/-- Exact affine endpoint-ordering integral at uniform density:
`∫_0^1 x (cos(3πx) - cos(πx)) dx = 16 / (9π²)`. -/
theorem affine_endpoint_order_eq :
    ∫ x in (0:ℝ)..1, x * (Real.cos (3 * Real.pi * x) - Real.cos (Real.pi * x)) =
      16 / (9 * Real.pi ^ 2) := by
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have h3pi : 3 * Real.pi ≠ 0 := mul_ne_zero three_ne_zero hpi
  have hsplit : (fun x : ℝ => x * (Real.cos (3 * Real.pi * x) - Real.cos (Real.pi * x))) =
      (fun x => x * Real.cos ((3 * Real.pi) * x) - x * Real.cos (Real.pi * x)) := by
    ext x; ring
  have hi1 : IntervalIntegrable (fun x : ℝ => x * Real.cos ((3 * Real.pi) * x)) volume (0:ℝ) 1 :=
    (continuous_id.mul (Real.continuous_cos.comp (continuous_const.mul continuous_id))).intervalIntegrable 0 1
  have hi2 : IntervalIntegrable (fun x : ℝ => x * Real.cos (Real.pi * x)) volume (0:ℝ) 1 :=
    (continuous_id.mul (Real.continuous_cos.comp (continuous_const.mul continuous_id))).intervalIntegrable 0 1
  rw [hsplit, intervalIntegral.integral_sub hi1 hi2,
    integral_x_cos_mul (3 * Real.pi) h3pi, integral_x_cos_mul Real.pi hpi]
  have hcos3 : Real.cos (3 * Real.pi) = -1 := by
    have : 3 * Real.pi = Real.pi + 2 * Real.pi := by ring
    rw [this, Real.cos_add_two_pi, Real.cos_pi]
  have hsin3 : Real.sin (3 * Real.pi) = 0 := by
    have : 3 * Real.pi = Real.pi + 2 * Real.pi := by ring
    rw [this, Real.sin_add_two_pi, Real.sin_pi]
  rw [hcos3, hsin3, Real.cos_pi, Real.sin_pi, Real.cos_zero]
  field_simp [hpi]
  ring

/-- Strict affine endpoint-ordering derivative at uniform density:
`∫_0^1 x (cos(3πx) - cos(πx)) dx > 0`. -/
theorem affine_endpoint_order :
    0 < ∫ x in (0:ℝ)..1, x * (Real.cos (3 * Real.pi * x) - Real.cos (Real.pi * x)) := by
  rw [affine_endpoint_order_eq]
  positivity

end
