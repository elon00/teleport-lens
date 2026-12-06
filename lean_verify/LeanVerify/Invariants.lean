import LeanVerify.Transitions
namespace LeanVerify
def teleport_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= teleport_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
