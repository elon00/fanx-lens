import LeanVerify.Correctness
namespace LeanVerify
def fanx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fanx_lensMint fanx_lensInit 2 (2 * fanx_lensUnitCostWei)).isSome = true := by decide
example : fanx_lensMint { fanx_lensInit with locked := 2 } 1 fanx_lensUnitCostWei = none := by decide
example : fanx_lensAcceptOwner fanx_lensInit 0 = none := by decide
end LeanVerify
