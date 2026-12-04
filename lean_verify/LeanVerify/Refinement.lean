import LeanVerify.Correctness
namespace LeanVerify
def btuxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (btuxMint btuxInit 2 (2 * btuxUnitCostWei)).isSome = true := by decide
example : btuxMint { btuxInit with locked := 2 } 1 btuxUnitCostWei = none := by decide
example : btuxAcceptOwner btuxInit 0 = none := by decide
end LeanVerify
