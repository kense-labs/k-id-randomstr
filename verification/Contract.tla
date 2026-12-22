---- MODULE Contract ----
\* sync: f69a20b05e4eaa72c73aae1d86379fb1a4c5db7a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f69a20b
\* anchor accepted: verification/model.k:5@f69a20b
\* anchor post: verification/model.k:5@f69a20b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,10,11,13}
Observed == {9,10,11,13}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f69a20b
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
