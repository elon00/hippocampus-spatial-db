import LeanVerify.Invariants
namespace LeanVerify
theorem hippocampus_spatial_db_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hippocampus_spatial_dbMint st amt val = none := by
  simp [hippocampus_spatial_dbMint, hLock]

theorem hippocampus_spatial_db_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hippocampus_spatial_dbUnitCostWei) : hippocampus_spatial_dbMint st amt val = none := by
  unfold hippocampus_spatial_dbMint
  simp [Nat.not_le_of_lt hUnder]

theorem hippocampus_spatial_db_zero_owner_rejected (st : ContractState) :
    hippocampus_spatial_dbAcceptOwner st 0 = none := by
  simp [hippocampus_spatial_dbAcceptOwner]
end LeanVerify
