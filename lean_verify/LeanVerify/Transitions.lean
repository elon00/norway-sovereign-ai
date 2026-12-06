import LeanVerify.State
namespace LeanVerify
def norway_sovereign_aiExecute (st : NodeGuardState) (nonce cost : Nat) (sigValid : Bool) : Option NodeGuardState :=
  if st.paused || !sigValid || st.usedNonces.contains nonce || st.spent + cost > norway_sovereign_aiQuotaCap then none
  else some { st with spent := st.spent + cost, usedNonces := nonce :: st.usedNonces }
end LeanVerify
