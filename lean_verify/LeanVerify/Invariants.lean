import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dao_treasury_risk_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dao_treasury_risk_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
