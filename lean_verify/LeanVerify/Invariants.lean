import LeanVerify.Transitions
namespace LeanVerify
def agrochain_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= agrochain_aiQuotaCap
end LeanVerify
