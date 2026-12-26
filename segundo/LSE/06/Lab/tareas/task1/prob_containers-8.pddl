(define (problem containers-8-0)
(:domain containers)
(:objects H G F E C B D A - container)

(:init (CLEAR A) (CLEAR D) (CLEAR B) (CLEAR C) (onfloor E) (onfloor F)
 (onfloor B) (onfloor C) (ON A G) (ON G E) (ON D H) (ON H F) (crane_empty))

(:goal (AND (ON D F) (ON F E) (ON E H) (ON H C) (ON C A) (ON A G) (ON G B)))

(:metric minimize (total-time))
)