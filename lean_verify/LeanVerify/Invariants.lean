import LeanVerify.Transitions
namespace LeanVerify
def newman_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= newman_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
