import LeanVerify.Transitions
namespace LeanVerify
def treasurx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= treasurx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
