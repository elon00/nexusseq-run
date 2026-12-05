import LeanVerify.Transitions
namespace LeanVerify
def nexusseq_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nexusseq_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
