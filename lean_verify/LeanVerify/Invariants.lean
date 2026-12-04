import LeanVerify.Transitions
namespace LeanVerify
def metalxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= metalxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
