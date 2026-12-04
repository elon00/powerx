import LeanVerify.Invariants
namespace LeanVerify
theorem powerx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : powerxMint st amt val = none := by
  simp [powerxMint, hLock]

theorem powerx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * powerxUnitCostWei) : powerxMint st amt val = none := by
  unfold powerxMint
  simp [Nat.not_le_of_lt hUnder]

theorem powerx_zero_owner_rejected (st : ContractState) :
    powerxAcceptOwner st 0 = none := by
  simp [powerxAcceptOwner]
end LeanVerify
