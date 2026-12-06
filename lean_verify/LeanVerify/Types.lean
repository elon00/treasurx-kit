-- Grounded in treasurx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def treasurx_kitUnitCostWei : Nat := 100000
def treasurx_kitMaxCap : Nat := 10000
def treasurx_kitDecimals : Nat := 18
inductive TreasurxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
