import LeanVerify.Invariants
namespace LeanVerify
theorem view_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : viewMint st amt val = none := by
  simp [viewMint, hLock]

theorem view_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * viewUnitCostWei) : viewMint st amt val = none := by
  unfold viewMint
  simp [Nat.not_le_of_lt hUnder]

theorem view_zero_owner_rejected (st : ContractState) :
    viewAcceptOwner st 0 = none := by
  simp [viewAcceptOwner]
end LeanVerify
