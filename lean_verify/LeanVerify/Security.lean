import LeanVerify.Invariants
namespace LeanVerify
theorem pascal_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pascalMint st amt val = none := by
  simp [pascalMint, hLock]

theorem pascal_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pascalUnitCostWei) : pascalMint st amt val = none := by
  unfold pascalMint
  simp [Nat.not_le_of_lt hUnder]

theorem pascal_zero_owner_rejected (st : ContractState) :
    pascalAcceptOwner st 0 = none := by
  simp [pascalAcceptOwner]
end LeanVerify
