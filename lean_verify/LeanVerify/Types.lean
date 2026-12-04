-- Grounded in gravit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gravitUnitCostWei : Nat := 1
def gravitMaxCap : Nat := 10000
def gravitDecimals : Nat := 9
inductive GravitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
