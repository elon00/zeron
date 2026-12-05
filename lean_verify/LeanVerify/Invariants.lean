import LeanVerify.Transitions
namespace LeanVerify
def zeronSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zeronMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
