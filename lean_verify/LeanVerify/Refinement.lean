import LeanVerify.Correctness
namespace LeanVerify
def ironInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ironMint ironInit 2 (2 * ironUnitCostWei)).isSome = true := by decide
example : ironMint { ironInit with locked := 2 } 1 ironUnitCostWei = none := by decide
example : ironAcceptOwner ironInit 0 = none := by decide
end LeanVerify
