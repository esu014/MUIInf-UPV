(
    define (problem containers-5-0)
    (:domain containers)
    (:objects 
        B E A C D - container 
        crane1 crane2 - crane
    )

    (:init 
        (CLEAR D) (CLEAR C) 
        (onfloor D) (onfloor A) 
        (ON C E) (ON E B) (ON B A)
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
    )

    (:goal 
        (AND 
            (ON A E) (ON E B) (ON B D) 
        )
    )

    (:metric 
        minimize (+ (total-time) (total-cost))
    )
)