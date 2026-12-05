-- Grounded in agrochain-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def agrochain_aiQuotaCap : Nat := 10000
def agrochain_aiEpochUnit : Nat := 100000
inductive AgrochainAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
