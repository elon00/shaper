-- Grounded in shaper (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shaperUnitCostWei : Nat := 1
def shaperMaxCap : Nat := 10000
def shaperDecimals : Nat := 9
inductive ShaperErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
