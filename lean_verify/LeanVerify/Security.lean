import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dao_treasury_risk_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dao_treasury_risk_testsMint st amt val = none := by
  simp [qmoosa_dao_treasury_risk_testsMint, hLock]

theorem qmoosa_dao_treasury_risk_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dao_treasury_risk_testsUnitCostWei) : qmoosa_dao_treasury_risk_testsMint st amt val = none := by
  unfold qmoosa_dao_treasury_risk_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dao_treasury_risk_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_dao_treasury_risk_testsAcceptOwner st 0 = none := by
  simp [qmoosa_dao_treasury_risk_testsAcceptOwner]
end LeanVerify
