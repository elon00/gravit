import LeanVerify.Correctness
namespace LeanVerify
def gravitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gravitMint gravitInit 2 (2 * gravitUnitCostWei)).isSome = true := by decide
example : gravitMint { gravitInit with locked := 2 } 1 gravitUnitCostWei = none := by decide
example : gravitAcceptOwner gravitInit 0 = none := by decide
end LeanVerify
