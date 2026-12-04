import LeanVerify.Correctness
namespace LeanVerify
def pascalInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pascalMint pascalInit 2 (2 * pascalUnitCostWei)).isSome = true := by decide
example : pascalMint { pascalInit with locked := 2 } 1 pascalUnitCostWei = none := by decide
example : pascalAcceptOwner pascalInit 0 = none := by decide
end LeanVerify
