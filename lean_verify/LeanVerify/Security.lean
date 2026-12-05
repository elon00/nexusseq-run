import LeanVerify.Invariants
namespace LeanVerify
theorem nexusseq_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nexusseq_runMint st amt val = none := by
  simp [nexusseq_runMint, hLock]

theorem nexusseq_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nexusseq_runUnitCostWei) : nexusseq_runMint st amt val = none := by
  unfold nexusseq_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem nexusseq_run_zero_owner_rejected (st : ContractState) :
    nexusseq_runAcceptOwner st 0 = none := by
  simp [nexusseq_runAcceptOwner]
end LeanVerify
