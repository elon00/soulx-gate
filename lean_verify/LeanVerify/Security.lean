import LeanVerify.Invariants
namespace LeanVerify
theorem soulx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : soulx_gateMint st amt val = none := by
  simp [soulx_gateMint, hLock]

theorem soulx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * soulx_gateUnitCostWei) : soulx_gateMint st amt val = none := by
  unfold soulx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem soulx_gate_zero_owner_rejected (st : ContractState) :
    soulx_gateAcceptOwner st 0 = none := by
  simp [soulx_gateAcceptOwner]
end LeanVerify
