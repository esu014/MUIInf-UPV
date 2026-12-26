(
    define (problem containers-17-0)
    (:domain containers)
    (:objects 
        C D E F B I J A N O K M P H G L Q - container 
        crane1 crane2 - crane
    )

    (:init 
        (CLEAR Q) (CLEAR L) (CLEAR G) (CLEAR H) (CLEAR P) 
        (onfloor M) (onfloor K) (onfloor O) (onfloor N) (onfloor P) 
        (ON Q A) (ON A J) (ON J I) (ON I B) (ON B M) (ON L F) (ON F E) (ON E K) (ON G D) (ON D C) (ON C O) (ON H N) 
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

        (= (duration-pick-up I) 4)
        (= (duration-put-down I) 5)
        (= (duration-stack I) 8)
        (= (duration-unstack I) 10)

        (= (duration-pick-up J) 5)
        (= (duration-put-down J) 6)
        (= (duration-stack J) 10)
        (= (duration-unstack J) 12)
        
        (= (duration-pick-up K) 3)
        (= (duration-put-down K) 4)
        (= (duration-stack K) 6)
        (= (duration-unstack K) 8)
        
        (= (duration-pick-up L) 6)
        (= (duration-put-down L) 7)
        (= (duration-stack L) 12)
        (= (duration-unstack L) 14)

        (= (duration-pick-up M) 4)
        (= (duration-put-down M) 6)
        (= (duration-stack M) 7)
        (= (duration-unstack M) 9)

        (= (duration-pick-up O) 3)
        (= (duration-put-down O) 5)
        (= (duration-stack O) 6)
        (= (duration-unstack O) 8)
        
        (= (duration-pick-up P) 6)
        (= (duration-put-down P) 8)
        (= (duration-stack P) 9)
        (= (duration-unstack P) 11)

        (= (duration-pick-up Q) 6)
        (= (duration-put-down Q) 8)
        (= (duration-stack Q) 9)
        (= (duration-unstack Q) 11)

        (= (duration-pick-up N) 3)
        (= (duration-put-down N) 5)
        (= (duration-stack N) 6)
        (= (duration-unstack N) 8)
    )

    (:goal (AND 
        (ON Q N) (ON N L) (ON L O) (ON O J) 
        (ON J H) (ON H C) (ON C E) (ON E M) 
        (ON M P) (ON P A) (ON A G) (ON G B) 
        (ON B I) (ON I K) (ON K F) (ON F D)
    ))

    (:metric 
        minimize (+ (total-time) (total-cost))
    )
)