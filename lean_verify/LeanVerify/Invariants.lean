import LeanVerify.Transitions
namespace LeanVerify
def solutionaiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solutionaiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
