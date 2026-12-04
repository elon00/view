import LeanVerify.Correctness
namespace LeanVerify
def viewInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (viewMint viewInit 2 (2 * viewUnitCostWei)).isSome = true := by decide
example : viewMint { viewInit with locked := 2 } 1 viewUnitCostWei = none := by decide
example : viewAcceptOwner viewInit 0 = none := by decide
end LeanVerify
