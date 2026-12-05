import LeanVerify.Transitions
namespace LeanVerify
def catholic_nuns_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= catholic_nuns_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
