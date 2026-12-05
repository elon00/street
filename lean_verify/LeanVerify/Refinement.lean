import LeanVerify.Correctness
namespace LeanVerify
def streetInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (streetMint streetInit 2 (2 * streetUnitCostWei)).isSome = true := by decide
example : streetMint { streetInit with locked := 2 } 1 streetUnitCostWei = none := by decide
example : streetAcceptOwner streetInit 0 = none := by decide
end LeanVerify
