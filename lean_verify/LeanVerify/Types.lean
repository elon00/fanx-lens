-- Grounded in fanx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fanx_lensUnitCostWei : Nat := 100000
def fanx_lensMaxCap : Nat := 10000
def fanx_lensDecimals : Nat := 18
inductive FanxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
