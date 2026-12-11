(
    define (problem containers-8-0)
    (:domain containers)
    (:objects 
        H G F E C B D A - container 
        crane1 crane2 - crane
    )

    (:init 
        (CLEAR A) (CLEAR D) (CLEAR B) (CLEAR C) 
        (onfloor E) (onfloor F) (onfloor B) (onfloor C) 
        (ON A G) (ON G E) (ON D H) (ON H F) 
        (crane_empty crane1) (crane_empty crane2)

        (= (total-cost) 0)
        
        (= (duration-pick-up A) 4)
        (= (duration-put-down A) 5)
        (= (duration-stack A) 8)
        (= (duration-unstack A) 10)

        (= (duration-pick-up B) 5)
        (= (duration-put-down B) 6)
        (= (duration-stack B) 10)
        (= (duration-unstack B) 12)
        
        (= (duration-pick-up C) 3)
        (= (duration-put-down C) 4)
        (= (duration-stack C) 6)
        (= (duration-unstack C) 8)
        
        (= (duration-pick-up D) 6)
        (= (duration-put-down D) 7)
        (= (duration-stack D) 12)
        (= (duration-unstack D) 14)

        (= (duration-pick-up E) 4)
        (= (duration-put-down E) 6)
        (= (duration-stack E) 7)
        (= (duration-unstack E) 9)

        (= (duration-pick-up F) 3)
        (= (duration-put-down F) 5)
        (= (duration-stack F) 6)
        (= (duration-unstack F) 8)
        
        (= (duration-pick-up G) 6)
        (= (duration-put-down G) 8)
        (= (duration-stack G) 9)
        (= (duration-unstack G) 11)

        (= (duration-pick-up H) 7)
        (= (duration-put-down H) 9)
        (= (duration-stack H) 10)
        (= (duration-unstack H) 12)
    )

    (:goal (AND
        (ON D F) (ON F E) (ON E H) (ON H C)
        (ON C A) (ON A G) (ON G B)
    ))

    (:metric 
        minimize (+ (total-time) (total-cost))
    )
)