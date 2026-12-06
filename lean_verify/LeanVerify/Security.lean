import LeanVerify.Invariants
namespace LeanVerify
theorem rollupgate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rollupgate_gateMint st amt val = none := by
  simp [rollupgate_gateMint, hLock]

theorem rollupgate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rollupgate_gateUnitCostWei) : rollupgate_gateMint st amt val = none := by
  unfold rollupgate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem rollupgate_gate_zero_owner_rejected (st : ContractState) :
    rollupgate_gateAcceptOwner st 0 = none := by
  simp [rollupgate_gateAcceptOwner]
end LeanVerify
