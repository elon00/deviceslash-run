import LeanVerify.Transitions
namespace LeanVerify
def deviceslash_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= deviceslash_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
