(
    define (problem containers-4-0)
    (:domain 
        containers
    )
    (:objects 
        D B A C - container
        crane1 crane2 - crane
    )

    (:init 
        (CLEAR C) (CLEAR A) (CLEAR B) (CLEAR D) 
        (onfloor C) (onfloor A) (onfloor B) (onfloor D) 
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
    )

    (:goal (AND 
        (ON D C) (ON C B) (ON B A)
    ))

    (:metric 
        minimize (+ (total-time) (total-cost))
    )
)