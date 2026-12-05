import LeanVerify.Transitions
namespace LeanVerify
def bch_crosschain_atomic_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_crosschain_atomic_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
