-- Grounded in bch-crosschain-atomic-ai (contracts/BCHSWAPProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_crosschain_atomic_aiUnitCostWei : Nat := 100000
def bch_crosschain_atomic_aiMaxCap : Nat := 10000
def bch_crosschain_atomic_aiDecimals : Nat := 9
inductive BchCrosschainAtomicAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
