import LeanVerify.Transitions
namespace LeanVerify
def norway_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= norway_sovereign_aiQuotaCap
end LeanVerify
