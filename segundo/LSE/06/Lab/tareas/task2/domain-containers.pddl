(define (domain containers)
(:requirements :typing :durative-actions :fluents)
(:types container - object)

(:predicates (on ?x - container ?y - container)
             (onfloor ?x - container)
             (clear ?x - container)
             (crane_empty)
             (holding ?x - container))
             
(:functions
    (duration-pick-up ?x - container)
    (duration-put-down ?x - container)
    (duration-stack ?x - container)
    (duration-unstack ?x - container)
)            

(:durative-action pick-up
 :parameters (?x - container)
 :duration (= ?duration (duration-pick-up ?x))
 :condition (and (at start (clear ?x)) 
                 (at start (onfloor ?x)) 
                 (at start (crane_empty)))
 :effect (and (at start (not (onfloor ?x)))
              (at start (not (clear ?x)))
              (at start (not (crane_empty)))
              (at end (holding ?x))) )

(:durative-action put-down
 :parameters (?x - container)
 :duration (= ?duration (duration-put-down ?x))
 :condition (and  (at start (holding ?x) ))
 :effect (and (at start (not (holding ?x)))
              (at end (clear ?x))
              (at end (crane_empty))
              (at end (onfloor ?x))))

(:durative-action stack
 :parameters (?x - container ?y - container)
 :duration (= ?duration (duration-stack ?x))
 :condition (and (at start (holding ?x)) 
                 (at start (clear ?y)))
 :effect (and (at start (not (holding ?x)))
              (at start (not (clear ?y)))
              (at end (clear ?x))
              (at end (crane_empty))
              (at end (on ?x ?y))))

(:durative-action unstack
 :parameters (?x - container ?y - container)
 :duration (= ?duration (duration-unstack ?x))
 :condition (and (at start (on ?x ?y)) 
                 (at start (clear ?x)) 
                 (at start (crane_empty)))
 :effect (and (at end (holding ?x))
              (at end (clear ?y))
              (at start (not (clear ?x)))
              (at start (not (crane_empty)))
              (at start (not (on ?x ?y)))))

)
