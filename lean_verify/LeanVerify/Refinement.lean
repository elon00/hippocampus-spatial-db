import LeanVerify.Correctness
namespace LeanVerify
def hippocampus_spatial_dbInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hippocampus_spatial_dbMint hippocampus_spatial_dbInit 2 (2 * hippocampus_spatial_dbUnitCostWei)).isSome = true := by decide
example : hippocampus_spatial_dbMint { hippocampus_spatial_dbInit with locked := 2 } 1 hippocampus_spatial_dbUnitCostWei = none := by decide
example : hippocampus_spatial_dbAcceptOwner hippocampus_spatial_dbInit 0 = none := by decide
end LeanVerify
