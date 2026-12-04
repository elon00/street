import LeanVerify.Transitions
namespace LeanVerify
def streetSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= streetMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
