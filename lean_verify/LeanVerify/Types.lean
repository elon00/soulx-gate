-- Grounded in soulx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def soulx_gateUnitCostWei : Nat := 100000
def soulx_gateMaxCap : Nat := 10000
def soulx_gateDecimals : Nat := 18
inductive SoulxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
