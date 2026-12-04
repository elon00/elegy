-- Grounded in elegy (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def elegyUnitCostWei : Nat := 1
def elegyMaxCap : Nat := 10000
def elegyDecimals : Nat := 9
inductive ElegyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
