-- Grounded in chunk (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chunkUnitCostWei : Nat := 1
def chunkMaxCap : Nat := 10000
def chunkDecimals : Nat := 9
inductive ChunkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
