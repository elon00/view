-- Grounded in view (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def viewUnitCostWei : Nat := 1
def viewMaxCap : Nat := 10000
def viewDecimals : Nat := 9
inductive ViewErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
