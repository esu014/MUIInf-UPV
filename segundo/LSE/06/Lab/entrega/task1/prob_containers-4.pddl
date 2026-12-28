(define (problem containers-4-0)
(:domain containers)
(:objects D B A C - container)

(:init (CLEAR C) (CLEAR A) (CLEAR B) (CLEAR D) (onfloor C) (onfloor A)
 (onfloor B) (onfloor D) (crane_empty))

(:goal (AND (ON D C) (ON C B) (ON B A)))

(:metric minimize (total-time))
)