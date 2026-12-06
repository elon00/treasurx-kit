import LeanVerify.Correctness
namespace LeanVerify
def treasurx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (treasurx_kitMint treasurx_kitInit 2 (2 * treasurx_kitUnitCostWei)).isSome = true := by decide
example : treasurx_kitMint { treasurx_kitInit with locked := 2 } 1 treasurx_kitUnitCostWei = none := by decide
example : treasurx_kitAcceptOwner treasurx_kitInit 0 = none := by decide
end LeanVerify
