import LeanVerify.Invariants
namespace LeanVerify
theorem evmcore_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : evmcore_runMint st amt val = none := by
  simp [evmcore_runMint, hLock]

theorem evmcore_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * evmcore_runUnitCostWei) : evmcore_runMint st amt val = none := by
  unfold evmcore_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem evmcore_run_zero_owner_rejected (st : ContractState) :
    evmcore_runAcceptOwner st 0 = none := by
  simp [evmcore_runAcceptOwner]
end LeanVerify
