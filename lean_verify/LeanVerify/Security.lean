import LeanVerify.Invariants
namespace LeanVerify
theorem ibn_al_haytham_ai_curve_price_nonzero (supply : Nat) :
    ibn_al_haytham_aiCurvePrice supply > 0 := by
  unfold ibn_al_haytham_aiCurvePrice ibn_al_haytham_aiInitialPrice
  omega

theorem ibn_al_haytham_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : ibn_al_haytham_aiDisburse st caller amt = none := by
  simp [ibn_al_haytham_aiDisburse, hAuth]

theorem ibn_al_haytham_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : ibn_al_haytham_aiDisburse st caller amt = none := by
  unfold ibn_al_haytham_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
