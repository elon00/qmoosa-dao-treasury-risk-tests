-- Grounded in qmoosa-dao-treasury-risk-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dao_treasury_risk_testsUnitCostWei : Nat := 100000
def qmoosa_dao_treasury_risk_testsMaxCap : Nat := 10000
def qmoosa_dao_treasury_risk_testsDecimals : Nat := 18
inductive QmoosaDaoTreasuryRiskTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
