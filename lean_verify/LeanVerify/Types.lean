-- Grounded in lepton (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def leptonUnitCostWei : Nat := 1
def leptonMaxCap : Nat := 10000
def leptonDecimals : Nat := 9
inductive LeptonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
