import LeanVerify.Invariants
namespace LeanVerify
theorem elegy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elegyMint st amt val = none := by
  simp [elegyMint, hLock]

theorem elegy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elegyUnitCostWei) : elegyMint st amt val = none := by
  unfold elegyMint
  simp [Nat.not_le_of_lt hUnder]

theorem elegy_zero_owner_rejected (st : ContractState) :
    elegyAcceptOwner st 0 = none := by
  simp [elegyAcceptOwner]
end LeanVerify
