import LeanVerify.Transitions
namespace LeanVerify
def cryptaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cryptaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
