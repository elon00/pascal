-- Grounded in pascal (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pascalUnitCostWei : Nat := 1
def pascalMaxCap : Nat := 10000
def pascalDecimals : Nat := 9
inductive PascalErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
