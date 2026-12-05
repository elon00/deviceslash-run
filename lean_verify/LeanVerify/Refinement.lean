import LeanVerify.Correctness
namespace LeanVerify
def deviceslash_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (deviceslash_runMint deviceslash_runInit 2 (2 * deviceslash_runUnitCostWei)).isSome = true := by decide
example : deviceslash_runMint { deviceslash_runInit with locked := 2 } 1 deviceslash_runUnitCostWei = none := by decide
example : deviceslash_runAcceptOwner deviceslash_runInit 0 = none := by decide
end LeanVerify
