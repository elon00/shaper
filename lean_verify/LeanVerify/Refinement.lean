import LeanVerify.Correctness
namespace LeanVerify
def shaperInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shaperMint shaperInit 2 (2 * shaperUnitCostWei)).isSome = true := by decide
example : shaperMint { shaperInit with locked := 2 } 1 shaperUnitCostWei = none := by decide
example : shaperAcceptOwner shaperInit 0 = none := by decide
end LeanVerify
