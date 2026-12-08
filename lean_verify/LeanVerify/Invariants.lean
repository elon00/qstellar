import LeanVerify.Transitions
namespace LeanVerify
def qstellarSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qstellarMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
