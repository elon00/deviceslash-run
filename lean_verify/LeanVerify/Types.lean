-- Grounded in deviceslash-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def deviceslash_runUnitCostWei : Nat := 100000
def deviceslash_runMaxCap : Nat := 10000
def deviceslash_runDecimals : Nat := 18
inductive DeviceslashRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
