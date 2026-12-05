import LeanVerify.Correctness
namespace LeanVerify
def hospitals_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hospitals_aiMint hospitals_aiInit 2 (2 * hospitals_aiUnitCostWei)).isSome = true := by decide
example : hospitals_aiMint { hospitals_aiInit with locked := 2 } 1 hospitals_aiUnitCostWei = none := by decide
example : hospitals_aiAcceptOwner hospitals_aiInit 0 = none := by decide
end LeanVerify
