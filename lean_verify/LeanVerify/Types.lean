-- Grounded in assetforge-ai (contracts/asset_forge/src/lib.rs, services/__init__.py, services/ai_agentics/agent_router.py, services/ai_agentics/__init__.py)
namespace LeanVerify
def assetforge_aiQuotaCap : Nat := 10000
def assetforge_aiEpochUnit : Nat := 100000
inductive AssetforgeAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
