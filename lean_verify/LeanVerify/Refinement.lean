import LeanVerify.Correctness
namespace LeanVerify
def newman_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (newman_aiMint newman_aiInit 2 (2 * newman_aiUnitCostWei)).isSome = true := by decide
example : newman_aiMint { newman_aiInit with locked := 2 } 1 newman_aiUnitCostWei = none := by decide
example : newman_aiAcceptOwner newman_aiInit 0 = none := by decide
end LeanVerify
