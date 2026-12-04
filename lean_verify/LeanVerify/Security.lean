import LeanVerify.Invariants
namespace LeanVerify
theorem iron_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ironMint st amt val = none := by
  simp [ironMint, hLock]

theorem iron_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ironUnitCostWei) : ironMint st amt val = none := by
  unfold ironMint
  simp [Nat.not_le_of_lt hUnder]

theorem iron_zero_owner_rejected (st : ContractState) :
    ironAcceptOwner st 0 = none := by
  simp [ironAcceptOwner]
end LeanVerify
