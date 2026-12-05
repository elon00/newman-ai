-- Grounded in newman-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def newman_aiUnitCostWei : Nat := 1
def newman_aiMaxCap : Nat := 10000
def newman_aiDecimals : Nat := 9
inductive NewmanAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
