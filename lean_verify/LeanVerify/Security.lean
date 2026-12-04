import LeanVerify.Invariants
namespace LeanVerify
theorem lepton_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : leptonMint st amt val = none := by
  simp [leptonMint, hLock]

theorem lepton_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * leptonUnitCostWei) : leptonMint st amt val = none := by
  unfold leptonMint
  simp [Nat.not_le_of_lt hUnder]

theorem lepton_zero_owner_rejected (st : ContractState) :
    leptonAcceptOwner st 0 = none := by
  simp [leptonAcceptOwner]
end LeanVerify
