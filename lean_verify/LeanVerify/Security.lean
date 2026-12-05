import LeanVerify.Invariants
namespace LeanVerify
theorem raidenx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : raidenx_gateMint st amt val = none := by
  simp [raidenx_gateMint, hLock]

theorem raidenx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * raidenx_gateUnitCostWei) : raidenx_gateMint st amt val = none := by
  unfold raidenx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem raidenx_gate_zero_owner_rejected (st : ContractState) :
    raidenx_gateAcceptOwner st 0 = none := by
  simp [raidenx_gateAcceptOwner]
end LeanVerify
