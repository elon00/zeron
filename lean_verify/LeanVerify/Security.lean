import LeanVerify.Invariants
namespace LeanVerify
theorem zeron_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zeronMint st amt val = none := by
  simp [zeronMint, hLock]

theorem zeron_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zeronUnitCostWei) : zeronMint st amt val = none := by
  unfold zeronMint
  simp [Nat.not_le_of_lt hUnder]

theorem zeron_zero_owner_rejected (st : ContractState) :
    zeronAcceptOwner st 0 = none := by
  simp [zeronAcceptOwner]
end LeanVerify
