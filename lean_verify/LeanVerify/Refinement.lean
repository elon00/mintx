import LeanVerify.Correctness
namespace LeanVerify
def mintxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mintxMint mintxInit 2 (2 * mintxUnitCostWei)).isSome = true := by decide
example : mintxMint { mintxInit with locked := 2 } 1 mintxUnitCostWei = none := by decide
example : mintxAcceptOwner mintxInit 0 = none := by decide
end LeanVerify
