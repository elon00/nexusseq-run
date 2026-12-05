import LeanVerify.Correctness
namespace LeanVerify
def nexusseq_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nexusseq_runMint nexusseq_runInit 2 (2 * nexusseq_runUnitCostWei)).isSome = true := by decide
example : nexusseq_runMint { nexusseq_runInit with locked := 2 } 1 nexusseq_runUnitCostWei = none := by decide
example : nexusseq_runAcceptOwner nexusseq_runInit 0 = none := by decide
end LeanVerify
