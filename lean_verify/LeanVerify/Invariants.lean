import LeanVerify.Transitions
namespace LeanVerify
def assetforge_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= assetforge_aiQuotaCap
end LeanVerify
