-- Grounded in nexusseq-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nexusseq_runUnitCostWei : Nat := 100000
def nexusseq_runMaxCap : Nat := 10000
def nexusseq_runDecimals : Nat := 18
inductive NexusseqRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
