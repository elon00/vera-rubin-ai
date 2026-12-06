import LeanVerify.Invariants
namespace LeanVerify
theorem vera_rubin_ai_curve_price_nonzero (supply : Nat) :
    vera_rubin_aiCurvePrice supply > 0 := by
  unfold vera_rubin_aiCurvePrice vera_rubin_aiInitialPrice
  omega

theorem vera_rubin_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : vera_rubin_aiDisburse st caller amt = none := by
  simp [vera_rubin_aiDisburse, hAuth]

theorem vera_rubin_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : vera_rubin_aiDisburse st caller amt = none := by
  unfold vera_rubin_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
