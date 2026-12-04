-- Grounded in btux (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def btuxUnitCostWei : Nat := 1
def btuxMaxCap : Nat := 10000
def btuxDecimals : Nat := 9
inductive BtuxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
