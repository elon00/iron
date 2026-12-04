import LeanVerify.Transitions
namespace LeanVerify
def ironSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ironMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
