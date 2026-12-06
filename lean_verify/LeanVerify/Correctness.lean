import LeanVerify.Security
namespace LeanVerify
theorem hippocampus_spatial_db_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hippocampus_spatial_dbMint st amt val = some st') :
    st'.totalSupply <= hippocampus_spatial_dbMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hippocampus_spatial_dbMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hippocampus_spatial_db_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hippocampus_spatial_dbMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hippocampus_spatial_dbMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
