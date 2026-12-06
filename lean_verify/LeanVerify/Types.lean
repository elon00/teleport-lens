-- Grounded in teleport-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def teleport_lensUnitCostWei : Nat := 100000
def teleport_lensMaxCap : Nat := 10000
def teleport_lensDecimals : Nat := 18
inductive TeleportLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
