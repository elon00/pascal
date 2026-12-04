import LeanVerify.Transitions
namespace LeanVerify
def pascalSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pascalMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
