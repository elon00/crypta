import LeanVerify.Invariants
namespace LeanVerify
theorem crypta_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cryptaMint st amt val = none := by
  simp [cryptaMint, hLock]

theorem crypta_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cryptaUnitCostWei) : cryptaMint st amt val = none := by
  unfold cryptaMint
  simp [Nat.not_le_of_lt hUnder]

theorem crypta_zero_owner_rejected (st : ContractState) :
    cryptaAcceptOwner st 0 = none := by
  simp [cryptaAcceptOwner]
end LeanVerify
