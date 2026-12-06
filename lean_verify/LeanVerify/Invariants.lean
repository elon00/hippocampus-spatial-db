import LeanVerify.Transitions
namespace LeanVerify
def hippocampus_spatial_dbSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hippocampus_spatial_dbMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
