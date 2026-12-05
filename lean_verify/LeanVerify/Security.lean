import LeanVerify.Invariants
namespace LeanVerify
theorem newman_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : newman_aiMint st amt val = none := by
  simp [newman_aiMint, hLock]

theorem newman_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * newman_aiUnitCostWei) : newman_aiMint st amt val = none := by
  unfold newman_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem newman_ai_zero_owner_rejected (st : ContractState) :
    newman_aiAcceptOwner st 0 = none := by
  simp [newman_aiAcceptOwner]
end LeanVerify
