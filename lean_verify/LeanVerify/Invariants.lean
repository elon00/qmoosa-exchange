import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_exchangeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_exchangeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
