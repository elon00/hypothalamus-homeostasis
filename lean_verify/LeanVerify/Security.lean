import LeanVerify.Invariants
namespace LeanVerify
theorem hypothalamus_homeostasis_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hypothalamus_homeostasisMint st amt val = none := by
  simp [hypothalamus_homeostasisMint, hLock]

theorem hypothalamus_homeostasis_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hypothalamus_homeostasisUnitCostWei) : hypothalamus_homeostasisMint st amt val = none := by
  unfold hypothalamus_homeostasisMint
  simp [Nat.not_le_of_lt hUnder]

theorem hypothalamus_homeostasis_zero_owner_rejected (st : ContractState) :
    hypothalamus_homeostasisAcceptOwner st 0 = none := by
  simp [hypothalamus_homeostasisAcceptOwner]
end LeanVerify
