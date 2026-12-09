-- Grounded in solutionai (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, backend/main.py)
namespace LeanVerify
def solutionaiUnitCostWei : Nat := 100000
def solutionaiMaxCap : Nat := 10000
def solutionaiDecimals : Nat := 18
inductive SolutionaiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
