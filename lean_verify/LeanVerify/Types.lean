-- Grounded in hippocampus-spatial-db (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def hippocampus_spatial_dbUnitCostWei : Nat := 100000
def hippocampus_spatial_dbMaxCap : Nat := 10000
def hippocampus_spatial_dbDecimals : Nat := 18
inductive HippocampusSpatialDbErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
