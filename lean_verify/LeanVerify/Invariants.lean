import LeanVerify.Transitions
namespace LeanVerify
def rollupgate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rollupgate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
