import LeanVerify.Invariants
namespace LeanVerify
theorem bch_crosschain_atomic_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_crosschain_atomic_aiMint st amt val = none := by
  simp [bch_crosschain_atomic_aiMint, hLock]

theorem bch_crosschain_atomic_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_crosschain_atomic_aiUnitCostWei) : bch_crosschain_atomic_aiMint st amt val = none := by
  unfold bch_crosschain_atomic_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_crosschain_atomic_ai_zero_owner_rejected (st : ContractState) :
    bch_crosschain_atomic_aiAcceptOwner st 0 = none := by
  simp [bch_crosschain_atomic_aiAcceptOwner]
end LeanVerify
