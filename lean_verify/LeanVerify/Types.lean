-- Grounded in crypta (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cryptaUnitCostWei : Nat := 1
def cryptaMaxCap : Nat := 10000
def cryptaDecimals : Nat := 9
inductive CryptaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
