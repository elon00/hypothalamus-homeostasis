import LeanVerify.Correctness
namespace LeanVerify
def hypothalamus_homeostasisInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hypothalamus_homeostasisMint hypothalamus_homeostasisInit 2 (2 * hypothalamus_homeostasisUnitCostWei)).isSome = true := by decide
example : hypothalamus_homeostasisMint { hypothalamus_homeostasisInit with locked := 2 } 1 hypothalamus_homeostasisUnitCostWei = none := by decide
example : hypothalamus_homeostasisAcceptOwner hypothalamus_homeostasisInit 0 = none := by decide
end LeanVerify
