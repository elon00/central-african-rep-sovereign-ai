import LeanVerify.Transitions
namespace LeanVerify
def central_african_rep_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= central_african_rep_sovereign_aiQuotaCap
end LeanVerify
