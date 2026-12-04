import LeanVerify.Transitions
namespace LeanVerify
def frenxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= frenxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
