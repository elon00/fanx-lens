import LeanVerify.Invariants
namespace LeanVerify
theorem fanx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fanx_lensMint st amt val = none := by
  simp [fanx_lensMint, hLock]

theorem fanx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fanx_lensUnitCostWei) : fanx_lensMint st amt val = none := by
  unfold fanx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem fanx_lens_zero_owner_rejected (st : ContractState) :
    fanx_lensAcceptOwner st 0 = none := by
  simp [fanx_lensAcceptOwner]
end LeanVerify
