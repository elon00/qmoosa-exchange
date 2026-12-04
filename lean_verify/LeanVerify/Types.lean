-- Grounded in qmoosa-exchange (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, tests/reality_check_harness.py)
namespace LeanVerify
def qmoosa_exchangeUnitCostWei : Nat := 100000
def qmoosa_exchangeMaxCap : Nat := 10000
def qmoosa_exchangeDecimals : Nat := 18
inductive QmoosaExchangeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
