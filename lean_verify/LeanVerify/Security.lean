import LeanVerify.Invariants
namespace LeanVerify
theorem solutionai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solutionaiMint st amt val = none := by
  simp [solutionaiMint, hLock]

theorem solutionai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solutionaiUnitCostWei) : solutionaiMint st amt val = none := by
  unfold solutionaiMint
  simp [Nat.not_le_of_lt hUnder]

theorem solutionai_zero_owner_rejected (st : ContractState) :
    solutionaiAcceptOwner st 0 = none := by
  simp [solutionaiAcceptOwner]
end LeanVerify
