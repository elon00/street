-- Grounded in street (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def streetUnitCostWei : Nat := 1
def streetMaxCap : Nat := 10000
def streetDecimals : Nat := 9
inductive StreetErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
