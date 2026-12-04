import LeanVerify.Invariants
namespace LeanVerify
theorem gravit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gravitMint st amt val = none := by
  simp [gravitMint, hLock]

theorem gravit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gravitUnitCostWei) : gravitMint st amt val = none := by
  unfold gravitMint
  simp [Nat.not_le_of_lt hUnder]

theorem gravit_zero_owner_rejected (st : ContractState) :
    gravitAcceptOwner st 0 = none := by
  simp [gravitAcceptOwner]
end LeanVerify
