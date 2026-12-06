import LeanVerify.Correctness
namespace LeanVerify
def evmcore_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (evmcore_runMint evmcore_runInit 2 (2 * evmcore_runUnitCostWei)).isSome = true := by decide
example : evmcore_runMint { evmcore_runInit with locked := 2 } 1 evmcore_runUnitCostWei = none := by decide
example : evmcore_runAcceptOwner evmcore_runInit 0 = none := by decide
end LeanVerify
