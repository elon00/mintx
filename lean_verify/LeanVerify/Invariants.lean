import LeanVerify.Transitions
namespace LeanVerify
def mintxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mintxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
