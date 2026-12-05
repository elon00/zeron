-- Grounded in zeron (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zeronUnitCostWei : Nat := 1
def zeronMaxCap : Nat := 10000
def zeronDecimals : Nat := 9
inductive ZeronErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
