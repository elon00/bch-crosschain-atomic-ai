import LeanVerify.Correctness
namespace LeanVerify
def bch_crosschain_atomic_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_crosschain_atomic_aiMint bch_crosschain_atomic_aiInit 2 (2 * bch_crosschain_atomic_aiUnitCostWei)).isSome = true := by decide
example : bch_crosschain_atomic_aiMint { bch_crosschain_atomic_aiInit with locked := 2 } 1 bch_crosschain_atomic_aiUnitCostWei = none := by decide
example : bch_crosschain_atomic_aiAcceptOwner bch_crosschain_atomic_aiInit 0 = none := by decide
end LeanVerify
