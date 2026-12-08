-- Grounded in qstellar (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, contracts/agent-payment/src/lib.rs)
namespace LeanVerify
def qstellarUnitCostWei : Nat := 100000
def qstellarMaxCap : Nat := 10000
def qstellarDecimals : Nat := 9
inductive QstellarErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
