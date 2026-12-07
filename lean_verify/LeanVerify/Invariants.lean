import LeanVerify.Transitions
namespace LeanVerify
def hypothalamus_homeostasisSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hypothalamus_homeostasisMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
