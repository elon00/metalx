import LeanVerify.Correctness
namespace LeanVerify
def metalxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (metalxMint metalxInit 2 (2 * metalxUnitCostWei)).isSome = true := by decide
example : metalxMint { metalxInit with locked := 2 } 1 metalxUnitCostWei = none := by decide
example : metalxAcceptOwner metalxInit 0 = none := by decide
end LeanVerify
