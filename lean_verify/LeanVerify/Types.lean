-- Grounded in hospitals-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def hospitals_aiUnitCostWei : Nat := 1
def hospitals_aiMaxCap : Nat := 10000
def hospitals_aiDecimals : Nat := 9
inductive HospitalsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
