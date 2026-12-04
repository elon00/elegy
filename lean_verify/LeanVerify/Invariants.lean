import LeanVerify.Transitions
namespace LeanVerify
def elegySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elegyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
