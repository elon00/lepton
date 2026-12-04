import LeanVerify.Correctness
namespace LeanVerify
def leptonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (leptonMint leptonInit 2 (2 * leptonUnitCostWei)).isSome = true := by decide
example : leptonMint { leptonInit with locked := 2 } 1 leptonUnitCostWei = none := by decide
example : leptonAcceptOwner leptonInit 0 = none := by decide
end LeanVerify
