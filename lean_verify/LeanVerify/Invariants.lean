import LeanVerify.Transitions
namespace LeanVerify
def soulx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= soulx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
