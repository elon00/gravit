import LeanVerify.Transitions
namespace LeanVerify
def gravitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gravitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
