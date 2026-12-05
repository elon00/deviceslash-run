import LeanVerify.Invariants
namespace LeanVerify
theorem deviceslash_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : deviceslash_runMint st amt val = none := by
  simp [deviceslash_runMint, hLock]

theorem deviceslash_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * deviceslash_runUnitCostWei) : deviceslash_runMint st amt val = none := by
  unfold deviceslash_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem deviceslash_run_zero_owner_rejected (st : ContractState) :
    deviceslash_runAcceptOwner st 0 = none := by
  simp [deviceslash_runAcceptOwner]
end LeanVerify
