import LeanVerify.Invariants
namespace LeanVerify
theorem street_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : streetMint st amt val = none := by
  simp [streetMint, hLock]

theorem street_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * streetUnitCostWei) : streetMint st amt val = none := by
  unfold streetMint
  simp [Nat.not_le_of_lt hUnder]

theorem street_zero_owner_rejected (st : ContractState) :
    streetAcceptOwner st 0 = none := by
  simp [streetAcceptOwner]
end LeanVerify
