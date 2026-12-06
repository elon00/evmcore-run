-- Grounded in evmcore-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def evmcore_runUnitCostWei : Nat := 100000
def evmcore_runMaxCap : Nat := 10000
def evmcore_runDecimals : Nat := 18
inductive EvmcoreRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
