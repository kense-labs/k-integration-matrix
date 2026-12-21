---- MODULE Contract ----
\* sync: 24325209448e79c406e2b1f1c3dfd4664df88e3c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@2432520
\* anchor accepted: verification/model.k:5@2432520
\* anchor post: verification/model.k:5@2432520
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,9,11}
Observed == {5,9,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@2432520
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
