import LeanVerify.Transitions
namespace LeanVerify
def shaperSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shaperMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
