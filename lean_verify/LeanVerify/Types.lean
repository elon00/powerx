-- Grounded in powerx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def powerxUnitCostWei : Nat := 1
def powerxMaxCap : Nat := 10000
def powerxDecimals : Nat := 9
inductive PowerxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
