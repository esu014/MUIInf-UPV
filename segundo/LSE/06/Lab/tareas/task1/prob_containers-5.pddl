(define (problem containers-5-0)
(:domain containers)
(:objects B E A C D - container)

(:init (CLEAR D) (CLEAR C) (onfloor D) (onfloor A) (ON C E) (ON E B) (ON B A)
 (crane_empty))

(:goal (AND (ON A E) (ON E B) (ON B D) ))

(:metric minimize (total-time))
)