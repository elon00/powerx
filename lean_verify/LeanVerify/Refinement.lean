import LeanVerify.Correctness
namespace LeanVerify
def powerxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (powerxMint powerxInit 2 (2 * powerxUnitCostWei)).isSome = true := by decide
example : powerxMint { powerxInit with locked := 2 } 1 powerxUnitCostWei = none := by decide
example : powerxAcceptOwner powerxInit 0 = none := by decide
end LeanVerify
