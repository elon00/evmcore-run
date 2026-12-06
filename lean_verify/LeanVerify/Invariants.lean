import LeanVerify.Transitions
namespace LeanVerify
def evmcore_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= evmcore_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
