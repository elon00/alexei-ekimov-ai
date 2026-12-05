import LeanVerify.Invariants
namespace LeanVerify
theorem alexei_ekimov_ai_curve_price_nonzero (supply : Nat) :
    alexei_ekimov_aiCurvePrice supply > 0 := by
  unfold alexei_ekimov_aiCurvePrice alexei_ekimov_aiInitialPrice
  omega

theorem alexei_ekimov_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : alexei_ekimov_aiDisburse st caller amt = none := by
  simp [alexei_ekimov_aiDisburse, hAuth]

theorem alexei_ekimov_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : alexei_ekimov_aiDisburse st caller amt = none := by
  unfold alexei_ekimov_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
