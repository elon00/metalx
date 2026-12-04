import LeanVerify.Invariants
namespace LeanVerify
theorem metalx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : metalxMint st amt val = none := by
  simp [metalxMint, hLock]

theorem metalx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * metalxUnitCostWei) : metalxMint st amt val = none := by
  unfold metalxMint
  simp [Nat.not_le_of_lt hUnder]

theorem metalx_zero_owner_rejected (st : ContractState) :
    metalxAcceptOwner st 0 = none := by
  simp [metalxAcceptOwner]
end LeanVerify
