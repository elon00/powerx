import LeanVerify.Transitions
namespace LeanVerify
def powerxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= powerxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
