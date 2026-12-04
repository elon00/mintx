import LeanVerify.Invariants
namespace LeanVerify
theorem mintx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mintxMint st amt val = none := by
  simp [mintxMint, hLock]

theorem mintx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mintxUnitCostWei) : mintxMint st amt val = none := by
  unfold mintxMint
  simp [Nat.not_le_of_lt hUnder]

theorem mintx_zero_owner_rejected (st : ContractState) :
    mintxAcceptOwner st 0 = none := by
  simp [mintxAcceptOwner]
end LeanVerify
