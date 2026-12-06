import LeanVerify.Transitions
namespace LeanVerify
def raidenx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= raidenx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
