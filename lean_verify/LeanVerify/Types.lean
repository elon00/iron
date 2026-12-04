-- Grounded in iron (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ironUnitCostWei : Nat := 1
def ironMaxCap : Nat := 10000
def ironDecimals : Nat := 9
inductive IronErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
