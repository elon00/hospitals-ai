import LeanVerify.Invariants
namespace LeanVerify
theorem hospitals_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hospitals_aiMint st amt val = none := by
  simp [hospitals_aiMint, hLock]

theorem hospitals_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hospitals_aiUnitCostWei) : hospitals_aiMint st amt val = none := by
  unfold hospitals_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hospitals_ai_zero_owner_rejected (st : ContractState) :
    hospitals_aiAcceptOwner st 0 = none := by
  simp [hospitals_aiAcceptOwner]
end LeanVerify
