import LeanVerify.State
namespace LeanVerify
def hippocampus_spatial_dbMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * hippocampus_spatial_dbUnitCostWei then none
  else if st.totalSupply + amount > hippocampus_spatial_dbMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def hippocampus_spatial_dbAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
