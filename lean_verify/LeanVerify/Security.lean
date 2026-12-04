import LeanVerify.Invariants
namespace LeanVerify
theorem chunk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chunkMint st amt val = none := by
  simp [chunkMint, hLock]

theorem chunk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chunkUnitCostWei) : chunkMint st amt val = none := by
  unfold chunkMint
  simp [Nat.not_le_of_lt hUnder]

theorem chunk_zero_owner_rejected (st : ContractState) :
    chunkAcceptOwner st 0 = none := by
  simp [chunkAcceptOwner]
end LeanVerify
