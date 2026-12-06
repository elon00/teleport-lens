import LeanVerify.Invariants
namespace LeanVerify
theorem teleport_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : teleport_lensMint st amt val = none := by
  simp [teleport_lensMint, hLock]

theorem teleport_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * teleport_lensUnitCostWei) : teleport_lensMint st amt val = none := by
  unfold teleport_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem teleport_lens_zero_owner_rejected (st : ContractState) :
    teleport_lensAcceptOwner st 0 = none := by
  simp [teleport_lensAcceptOwner]
end LeanVerify
