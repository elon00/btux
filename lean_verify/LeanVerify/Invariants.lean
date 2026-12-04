import LeanVerify.Transitions
namespace LeanVerify
def btuxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= btuxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
