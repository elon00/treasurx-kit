import LeanVerify.Invariants
namespace LeanVerify
theorem treasurx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : treasurx_kitMint st amt val = none := by
  simp [treasurx_kitMint, hLock]

theorem treasurx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * treasurx_kitUnitCostWei) : treasurx_kitMint st amt val = none := by
  unfold treasurx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem treasurx_kit_zero_owner_rejected (st : ContractState) :
    treasurx_kitAcceptOwner st 0 = none := by
  simp [treasurx_kitAcceptOwner]
end LeanVerify
