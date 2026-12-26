(define (domain containers)
(:requirements :typing :durative-actions :fluents)
(:types
    container - object
    crane - object
)

(:predicates
    (on ?x - container ?y - container)
    (onfloor ?x - container)
    (clear ?x - container)
    (crane_empty ?z - crane)
    (holding ?z - crane ?x - container)
)
             
(:functions
    (duration-pick-up ?x - container)
    (duration-put-down ?x - container)
    (duration-stack ?x - container)
    (duration-unstack ?x - container)
    (total-cost)
)            

(:durative-action pick-up
 :parameters (?z - crane ?x - container)
 :duration (= ?duration (duration-pick-up ?x))
 :condition (and (at start (clear ?x)) 
                 (at start (onfloor ?x)) 
                 (at start (crane_empty ?z)))
 :effect (and (at start (not (onfloor ?x)))
              (at start (not (clear ?x)))
              (at start (not (crane_empty ?z)))
              (at end (holding ?z ?x))
              (at end (increase (total-cost) 2))))

(:durative-action put-down
 :parameters (?z - crane ?x - container)
 :duration (= ?duration (duration-put-down ?x))
 :condition (and  (at start (holding ?z ?x) ))
 :effect (and (at start (not (holding ?z ?x)))
              (at end (clear ?x))
              (at end (crane_empty ?z))
              (at end (onfloor ?x))
              (at end (increase (total-cost) 3))))

(:durative-action stack
 :parameters (?z - crane ?x - container ?y - container)
 :duration (= ?duration (duration-stack ?x))
 :condition (and (at start (holding ?z ?x)) 
                 (at start (clear ?y)))
 :effect (and (at start (not (holding ?z ?x)))
              (at start (not (clear ?y)))
              (at end (clear ?x))
              (at end (crane_empty ?z))
              (at end (on ?x ?y))
              (at end (increase (total-cost) 5))))

(:durative-action unstack
 :parameters (?z - crane ?x - container ?y - container)
 :duration (= ?duration (duration-unstack ?x))
 :condition (and (at start (on ?x ?y)) 
                 (at start (clear ?x)) 
                 (at start (crane_empty ?z)))
 :effect (and (at end (holding ?z ?x))
              (at end (clear ?y))
              (at end (increase (total-cost) 6))
              (at start (not (clear ?x)))
              (at start (not (crane_empty ?z)))
              (at start (not (on ?x ?y)))))

)
