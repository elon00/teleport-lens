import LeanVerify.Correctness
namespace LeanVerify
def teleport_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (teleport_lensMint teleport_lensInit 2 (2 * teleport_lensUnitCostWei)).isSome = true := by decide
example : teleport_lensMint { teleport_lensInit with locked := 2 } 1 teleport_lensUnitCostWei = none := by decide
example : teleport_lensAcceptOwner teleport_lensInit 0 = none := by decide
end LeanVerify
