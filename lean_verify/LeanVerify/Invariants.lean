import LeanVerify.Transitions
namespace LeanVerify
def grenada_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= grenada_sovereign_aiQuotaCap
end LeanVerify
