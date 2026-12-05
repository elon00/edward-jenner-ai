import LeanVerify.Invariants
namespace LeanVerify
theorem edward_jenner_ai_curve_price_nonzero (supply : Nat) :
    edward_jenner_aiCurvePrice supply > 0 := by
  unfold edward_jenner_aiCurvePrice edward_jenner_aiInitialPrice
  omega

theorem edward_jenner_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : edward_jenner_aiDisburse st caller amt = none := by
  simp [edward_jenner_aiDisburse, hAuth]

theorem edward_jenner_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : edward_jenner_aiDisburse st caller amt = none := by
  unfold edward_jenner_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
