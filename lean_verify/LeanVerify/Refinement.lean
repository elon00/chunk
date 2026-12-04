import LeanVerify.Correctness
namespace LeanVerify
def chunkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chunkMint chunkInit 2 (2 * chunkUnitCostWei)).isSome = true := by decide
example : chunkMint { chunkInit with locked := 2 } 1 chunkUnitCostWei = none := by decide
example : chunkAcceptOwner chunkInit 0 = none := by decide
end LeanVerify
