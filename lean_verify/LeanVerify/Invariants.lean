import LeanVerify.Transitions
namespace LeanVerify
def viewSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= viewMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
