(
    define (domain multimodal)
    (:requirements :typing :durative-actions :fluents)

    (:types
        location locatable city - object
        driver parcel vehicle - locatable
        truck train plane ship - vehicle
        airport station home port - location
    )
    
    (:predicates
        (ambient ?p - parcel)
        (requires-cooling ?p - parcel)
        (refrigerated ?t - truck)
        (sea-link ?from ?to - port)
        (rail-air-allowed ?p - parcel)
        (at ?parcel - locatable ?loc - location)
        (in ?p - parcel ?v - vehicle)
        (driving ?d - driver ?v - truck)
        (link ?x ?y - location) (path ?x ?y - location)
        (empty ?v - truck)
        (in-city ?place - location ?city - city)
    )

    (:functions
        (num-movimientos-ship ?s - ship)
        (time-to-walk ?loc ?loc1 - location)
        (time-to-drive ?loc ?loc1 - location)
        (time-to-fly ?loc ?loc1 - airport)
        (time-to-train ?loc ?loc1 - station)
        (weight ?parcel - parcel)
        (free-capacity ?v - truck)
    )

    ; =========================
    ; TRUCK ACTIONS
    ; =========================

    (:durative-action LOAD-TRUCK
        :parameters (
            ?obj - parcel
            ?truck - truck
            ?loc - location
        )
        :duration (= ?duration 2)
        :condition (and
            (at start (ambient ?obj))
            (over all (at ?truck ?loc)) 
            (at start (at ?obj ?loc))
            (at start (>= (free-capacity ?truck) (weight ?obj)))
        )
        :effect (and 
            (at start (not (at ?obj ?loc))) 
            (at end (in ?obj ?truck))
            (at start (decrease (free-capacity ?truck) (weight ?obj)))
        )
    )

    (:durative-action LOAD-REFRIG-TRUCK
        :parameters (
            ?obj - parcel
            ?truck - truck
            ?loc - location
        )
        :duration (= ?duration 2)
        :condition (and
            (at start (requires-cooling ?obj))
            (at start (refrigerated ?truck))
            (over all (at ?truck ?loc)) 
            (at start (at ?obj ?loc))
            (at start (>= (free-capacity ?truck) (weight ?obj)))
        )
        :effect (and 
            (at start (not (at ?obj ?loc))) 
            (at end (in ?obj ?truck))
            (at start (decrease (free-capacity ?truck) (weight ?obj)))
        )
    )

    (:durative-action UNLOAD-TRUCK
        :parameters (
            ?obj - parcel
            ?truck - truck
            ?loc - location
        )
        :duration (= ?duration 2)
        :condition (and 
            (over all (at ?truck ?loc)) 
            (at start (in ?obj ?truck))
        )
        :effect (and 
            (at start (not (in ?obj ?truck))) 
            (at end (at ?obj ?loc))
            (at end (increase (free-capacity ?truck) (weight ?obj)))
        )
    )

    (:durative-action BOARD-TRUCK
        :parameters
        (?driver - driver
            ?truck - truck
            ?loc - location)
        :duration (= ?duration 1)
        :condition
        (and (over all (at ?truck ?loc)) 
                (at start (at ?driver ?loc))
                (at start (empty ?truck)))
        :effect
        (and (at start (not (at ?driver ?loc)))
                (at end (driving ?driver ?truck)) 
                (at start (not (empty ?truck))))
    )

    (:durative-action DISEMBARK-TRUCK
        :parameters (
            ?driver - driver
            ?truck - truck
            ?loc - location
        )
        :duration (= ?duration 1)
        :condition (and 
            (over all (at ?truck ?loc)) 
            (at start (driving ?driver ?truck))
        )
        :effect (and 
            (at start (not (driving ?driver ?truck)))
            (at end (at ?driver ?loc)) 
            (at end (empty ?truck))
        )
    )

    (:durative-action DRIVE-TRUCK
        :parameters (
            ?truck - truck
            ?loc-from - location
            ?loc-to - location
            ?driver - driver
            ?city - city
        )
        :duration (= ?duration (time-to-drive ?loc-from ?loc-to))
        :condition (and 
            (at start (in-city ?loc-from ?city))
            (at start (in-city ?loc-to ?city))
            (at start (at ?truck ?loc-from))
            (at start (link ?loc-from ?loc-to))
            (over all (driving ?driver ?truck)) 
        )
        :effect (and
            (at start (not (at ?truck ?loc-from)))
            (at end (at ?truck ?loc-to))
        )
    )

    ; =========================
    ; TRAIN ACTIONS
    ; =========================

    (:durative-action LOAD-TRAIN
        :parameters (
            ?obj - parcel
            ?train - train
            ?loc - station
        )
        :duration (= ?duration 2)
        :condition (and
            (at start (rail-air-allowed ?obj))
            (over all (at ?train ?loc)) 
            (at start (at ?obj ?loc))
        )
        :effect (and 
            (at start (not (at ?obj ?loc))) 
            (at end (in ?obj ?train))
        )
    )

    (:durative-action UNLOAD-TRAIN
        :parameters (
            ?obj - parcel
            ?train - train
            ?loc - station
        )
        :duration (= ?duration 2)
        :condition (and 
            (over all (at ?train ?loc)) 
            (at start (in ?obj ?train))
        )
        :effect (and 
            (at start (not (in ?obj ?train))) 
            (at end (at ?obj ?loc))
        )
    )

    (:durative-action DRIVE-TRAIN
        :parameters (
            ?train - train
            ?loc-from - station
            ?loc-to - station
        )
        :duration (= ?duration (time-to-train ?loc-from ?loc-to))
        :condition (and 
            (at start (at ?train ?loc-from))
        )
        :effect (and
            (at start (not (at ?train ?loc-from)))
            (at end (at ?train ?loc-to))
        )
    )

    ; =========================
    ; PLANE ACTIONS
    ; =========================

    (:durative-action LOAD-PLANE
        :parameters (
            ?obj - parcel
            ?plane - plane
            ?loc - airport
        )
        :duration (= ?duration 2)
        :condition (and
            (at start (rail-air-allowed ?obj))
            (over all (at ?plane ?loc)) 
            (at start (at ?obj ?loc))
        )
        :effect (and 
            (at start (not (at ?obj ?loc))) 
            (at end (in ?obj ?plane))
        )
    )

    (:durative-action UNLOAD-PLANE
        :parameters (
            ?obj - parcel
            ?plane - plane
            ?loc - airport
        )
        :duration (= ?duration 2)
        :condition (and 
            (over all (at ?plane ?loc)) 
            (at start (in ?obj ?plane))
        )
        :effect (and 
            (at start (not (in ?obj ?plane))) 
            (at end (at ?obj ?loc))
        )
    )

    (:durative-action DRIVE-PLANE
        :parameters (
            ?plane - plane
            ?loc-from - airport
            ?loc-to - airport
        )
        :duration (= ?duration (time-to-fly ?loc-from ?loc-to))
        :condition (and 
            (at start (at ?plane ?loc-from))
        )
        :effect (and
            (at start (not (at ?plane ?loc-from)))
            (at end (at ?plane ?loc-to))
        )
    )

    ; =========================
    ; SHIP ACTIONS
    ; =========================

    (:durative-action LOAD-SHIP
        :parameters (
            ?obj - parcel
            ?ship - ship
            ?loc - port
        )
        :duration (= ?duration 2)
        :condition (and
            (at start (ambient ?obj))
            (over all (at ?ship ?loc)) 
            (at start (at ?obj ?loc))
        )
        :effect (and 
            (at start (not (at ?obj ?loc))) 
            (at end (in ?obj ?ship))
        )
    )

    (:durative-action UNLOAD-SHIP
        :parameters (
            ?obj - parcel
            ?ship - ship
            ?loc - port
        )
        :duration (= ?duration 2)
        :condition (and 
            (over all (at ?ship ?loc)) 
            (at start (in ?obj ?ship))
        )
        :effect (and 
            (at start (not (in ?obj ?ship))) 
            (at end (at ?obj ?loc))
        )
    )

    (:durative-action SAIL
        :parameters (?ship - ship ?from ?to - port)
        :duration (= ?duration 30)
        :condition (and
            (at start (at ?ship ?from))
            (at start (sea-link ?from ?to))
        )
        :effect (and
            (at start (not (at ?ship ?from)))
            (at end (at ?ship ?to))
            (at end (increase (num-movimientos-ship ?ship) 1))
        )
    )

    ; =========================
    ; WALK ACTIONS
    ; =========================

    (:durative-action WALK
        :parameters (
            ?driver - driver
            ?loc-from - location
            ?loc-to - location
            ?city - city
        )
        :duration (= ?duration (time-to-walk ?loc-from ?loc-to))
        :condition (and 
            (at start (at ?driver ?loc-from))
            (at start (path ?loc-from ?loc-to))
            (at start (in-city ?loc-from ?city))
            (at start (in-city ?loc-to ?city))
        )
        :effect (and 
            (at start (not (at ?driver ?loc-from)))
            (at end (at ?driver ?loc-to))
        )
    )
)
