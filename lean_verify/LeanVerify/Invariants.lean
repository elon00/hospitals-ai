import LeanVerify.Transitions
namespace LeanVerify
def hospitals_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hospitals_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
