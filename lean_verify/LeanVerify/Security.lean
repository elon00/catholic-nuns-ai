import LeanVerify.Invariants
namespace LeanVerify
theorem catholic_nuns_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : catholic_nuns_aiMint st amt val = none := by
  simp [catholic_nuns_aiMint, hLock]

theorem catholic_nuns_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * catholic_nuns_aiUnitCostWei) : catholic_nuns_aiMint st amt val = none := by
  unfold catholic_nuns_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem catholic_nuns_ai_zero_owner_rejected (st : ContractState) :
    catholic_nuns_aiAcceptOwner st 0 = none := by
  simp [catholic_nuns_aiAcceptOwner]
end LeanVerify
