import LeanVerify.Correctness
namespace LeanVerify
def elegyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elegyMint elegyInit 2 (2 * elegyUnitCostWei)).isSome = true := by decide
example : elegyMint { elegyInit with locked := 2 } 1 elegyUnitCostWei = none := by decide
example : elegyAcceptOwner elegyInit 0 = none := by decide
end LeanVerify
