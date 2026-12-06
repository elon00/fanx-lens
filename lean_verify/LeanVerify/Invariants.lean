import LeanVerify.Transitions
namespace LeanVerify
def fanx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fanx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
