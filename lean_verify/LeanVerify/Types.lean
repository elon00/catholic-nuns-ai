-- Grounded in catholic-nuns-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def catholic_nuns_aiUnitCostWei : Nat := 1
def catholic_nuns_aiMaxCap : Nat := 10000
def catholic_nuns_aiDecimals : Nat := 9
inductive CatholicNunsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
