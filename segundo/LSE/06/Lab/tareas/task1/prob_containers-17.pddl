(define (problem containers-17-0)
(:domain containers)
(:objects C D E F B I J A N O K M P H G L Q - container)

(:init (CLEAR Q) (CLEAR L) (CLEAR G) (CLEAR H) (CLEAR P) (onfloor M)
 (onfloor K) (onfloor O) (onfloor N) (onfloor P) (ON Q A) (ON A J) (ON J I)
 (ON I B) (ON B M) (ON L F) (ON F E) (ON E K) (ON G D) (ON D C) (ON C O)
 (ON H N) (crane_empty))

(:goal (AND (ON Q N) (ON N L) (ON L O) (ON O J) (ON J H) (ON H C) (ON C E)
            (ON E M) (ON M P) (ON P A) (ON A G) (ON G B) (ON B I) (ON I K)
            (ON K F) (ON F D)))

(:metric minimize (total-time))
)