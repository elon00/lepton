import LeanVerify.Transitions
namespace LeanVerify
def leptonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= leptonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
