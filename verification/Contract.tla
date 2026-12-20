---- MODULE Contract ----
\* sync: 4d48f4c16a062ce2c238f5922b4a12c7c8cacb0d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4d48f4c
\* anchor accepted: verification/model.k:5@4d48f4c
\* anchor post: verification/model.k:5@4d48f4c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,6,7,10,11}
Observed == {2,3,4,6,7,10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4d48f4c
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
