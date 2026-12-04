import LeanVerify.Transitions
namespace LeanVerify
def chunkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chunkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
