import LeanVerify.Invariants
namespace LeanVerify
theorem shaper_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shaperMint st amt val = none := by
  simp [shaperMint, hLock]

theorem shaper_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shaperUnitCostWei) : shaperMint st amt val = none := by
  unfold shaperMint
  simp [Nat.not_le_of_lt hUnder]

theorem shaper_zero_owner_rejected (st : ContractState) :
    shaperAcceptOwner st 0 = none := by
  simp [shaperAcceptOwner]
end LeanVerify
