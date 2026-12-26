(
    define (problem multimodal)
    (:domain multimodal)
    (:objects 
        city1 city2 city3 - city	
    	home1 home2 home3 home4 - home
        airport1 airport2 - airport
        station1 station2 station3 station4 - station
        truck1 truck2 truck3 truck4 truck-refrig - truck
        driver1 driver2 driver3 - driver
        train1 train2 - train
        plane1 plane2 - plane
        parcel1 parcel2 parcel3 parcel4 - parcel
        ship1 - ship
        port1 port3 - port
    )

    (:init
        ; Sea terminals in city1 and city3
        (in-city port1 city1)
        (in-city port3 city3)
        (link home1 port1)
        (link port1 home1)
        (link home3 port3)
        (link port3 home3)
        (= (time-to-drive home1 port1) 5)
        (= (time-to-drive port1 home1) 5)
        (= (time-to-drive home3 port3) 6)
        (= (time-to-drive port3 home3) 6)

        (at ship1 port1)
        (sea-link port1 port3)
        (sea-link port3 port1)
        (= (num-movimientos-ship ship1) 0)
        (rail-air-allowed parcel1)
        (rail-air-allowed parcel2)
        (ambient parcel1)
        (ambient parcel2)
        (ambient parcel3)
        (requires-cooling parcel4)
        (refrigerated truck-refrig)

        ; =========================
        ; CITY LOCATIONS
        ; =========================

        ; City 1
        (in-city home1 city1)
        (in-city airport1 city1)
        (in-city station1 city1)
        (in-city station2 city1)

        ; City 2
        (in-city home2 city2)
        (in-city airport2 city2)
        (in-city station3 city2)

        ; City 3
        (in-city home3 city3)
        (in-city home4 city3)
        (in-city station4 city3)

        ; =========================
        ; INITIAL LOCATIONS
        ; =========================

        ; Parcel locations
        (at parcel1 home2)
        (at parcel2 home1)
        (at parcel3 home3)
        (at parcel4 home1)

        ; Truck locations
        (at truck1 station1)
        (at truck-refrig station1)
        (at truck2 airport1)
        (at truck3 airport2)
        (at truck4 home3)

        ; Driver locations
        (at driver1 station2)
        (at driver2 home2)
        (at driver3 home3)

        ; Train locations
        (at train1 station2)
        (at train2 station4)

        ; Plane locations
        (at plane1 airport1)
        (at plane2 airport2)	

        ; Empty trucks
        (empty truck1)
        (empty truck2)
        (empty truck3)
        (empty truck4)
        (empty truck-refrig)

        ; =========================
        ; CITY 1
        ; =========================

        ; Road connections
        (link home1 airport1)
        (link airport1 home1)
        (link home1 station1)
        (link station1 home1)
        (link home1 station2)
        (link station2 home1)
        (link airport1 station1)
        (link station1 airport1)
        (link airport1 station2)
        (link station2 airport1)
        (link station1 station2)
        (link station2 station1)

        ; Walking paths
        (path home1 airport1)
        (path airport1 home1)
        (path home1 station1)
        (path station1 home1)
        (path home1 station2)
        (path station2 home1)
        (path airport1 station1)
        (path station1 airport1)
        (path airport1 station2)
        (path station2 airport1)
        (path station1 station2)
        (path station2 station1)

        ; Driving times
        (= (time-to-drive home1 airport1) 5)
        (= (time-to-drive airport1 home1) 5)
        (= (time-to-drive home1 station1) 7)
        (= (time-to-drive station1 home1) 7)
        (= (time-to-drive home1 station2) 8)
        (= (time-to-drive station2 home1) 8)
        (= (time-to-drive airport1 station1) 9)
        (= (time-to-drive station1 airport1) 9)
        (= (time-to-drive airport1 station2) 6)
        (= (time-to-drive station2 airport1) 6)
        (= (time-to-drive station1 station2) 5)
        (= (time-to-drive station2 station1) 5)

        ; Walking times
        (= (time-to-walk home1 airport1) 10)
        (= (time-to-walk airport1 home1) 10)
        (= (time-to-walk home1 station1) 14)
        (= (time-to-walk station1 home1) 14)
        (= (time-to-walk home1 station2) 16)
        (= (time-to-walk station2 home1) 16)
        (= (time-to-walk airport1 station1) 18)
        (= (time-to-walk station1 airport1) 18)
        (= (time-to-walk airport1 station2) 12)
        (= (time-to-walk station2 airport1) 12)
        (= (time-to-walk station1 station2) 10)
        (= (time-to-walk station2 station1) 10)


        ; =========================
        ; CITY 2
        ; =========================

        ; Road connections
        (link home2 airport2)
        (link airport2 home2)
        (link home2 station3)
        (link station3 home2)
        (link airport2 station3)
        (link station3 airport2)

        ; Walking paths
        (path home2 airport2)
        (path airport2 home2)
        (path home2 station3)
        (path station3 home2)
        (path airport2 station3)
        (path station3 airport2)

        ; Driving times
        (= (time-to-drive home2 airport2) 5)
        (= (time-to-drive airport2 home2) 5)
        (= (time-to-drive home2 station3) 7)
        (= (time-to-drive station3 home2) 7)
        (= (time-to-drive airport2 station3) 8)
        (= (time-to-drive station3 airport2) 8)

        ; Walking times
        (= (time-to-walk home2 airport2) 10)
        (= (time-to-walk airport2 home2) 10)
        (= (time-to-walk home2 station3) 14)
        (= (time-to-walk station3 home2) 14)
        (= (time-to-walk airport2 station3) 16)
        (= (time-to-walk station3 airport2) 16)


        ; =========================
        ; CITY 3
        ; =========================

        ; Road connections
        (link home3 station4)
        (link station4 home3)
        (link home4 station4)
        (link station4 home4)

        ; Walking paths
        (path home3 station4)
        (path station4 home3)
        (path home4 station4)
        (path station4 home4)

        ; Driving times
        (= (time-to-drive home3 station4) 6)
        (= (time-to-drive station4 home3) 6)
        (= (time-to-drive home4 station4) 4)
        (= (time-to-drive station4 home4) 4)

        ; Walking times
        (= (time-to-walk home3 station4) 12)
        (= (time-to-walk station4 home3) 12)
        (= (time-to-walk home4 station4) 8)
        (= (time-to-walk station4 home4) 8)

        ; =========================
        ; TRAIN & PLANE TRAVEL TIMES
        ; =========================

        ; Train travel times
        (= (time-to-train station1 station2) 10)
        (= (time-to-train station2 station1) 10)

        (= (time-to-train station1 station3) 30)
        (= (time-to-train station3 station1) 30)

        (= (time-to-train station1 station4) 40)
        (= (time-to-train station4 station1) 40)

        (= (time-to-train station2 station3) 25)
        (= (time-to-train station3 station2) 25)

        (= (time-to-train station2 station4) 35)
        (= (time-to-train station4 station2) 35)

        (= (time-to-train station3 station4) 45)
        (= (time-to-train station4 station3) 45)

        ; Plane travel times
        (= (time-to-fly airport1 airport2) 15)
        (= (time-to-fly airport2 airport1) 15)

        ; =========================
        ; WEIGHTS & CAPACITIES
        ; =========================
        
        ; Parcel weights
        (= (weight parcel1) 10)
        (= (weight parcel2) 15)
        (= (weight parcel3) 20)
        (= (weight parcel4) 20)

        ; Truck capacities
        (= (free-capacity truck1) 20)
        (= (free-capacity truck2) 30)
        (= (free-capacity truck3) 20)
        (= (free-capacity truck4) 30)
        (= (free-capacity truck-refrig) 20)
    )

    (:goal (AND 
        (at parcel1 home4) (at parcel2 home4)
        (at parcel3 home1)
        (at parcel4 station2)
        (at truck-refrig station1)
    ))

    (:metric 
        minimize (+ (* 2 (total-time)) (* 3 (num-movimientos-ship ship1)))
    )
)
