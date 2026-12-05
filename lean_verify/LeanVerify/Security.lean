import LeanVerify.Invariants
namespace LeanVerify
theorem evangelista_torricelli_ai_curve_price_nonzero (supply : Nat) :
    evangelista_torricelli_aiCurvePrice supply > 0 := by
  unfold evangelista_torricelli_aiCurvePrice evangelista_torricelli_aiInitialPrice
  omega

theorem evangelista_torricelli_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : evangelista_torricelli_aiDisburse st caller amt = none := by
  simp [evangelista_torricelli_aiDisburse, hAuth]

theorem evangelista_torricelli_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : evangelista_torricelli_aiDisburse st caller amt = none := by
  unfold evangelista_torricelli_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
