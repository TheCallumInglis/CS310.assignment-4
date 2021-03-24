(define (problem A4P1)
    (:domain fap1)

    (:objects
        fBoatyMcBoatFace
        hOban hCastlebay hCraignure
        c1 c2
    )
    
    (:init
        (ferry fBoatyMcBoatFace)    ;; Ferry

        (harbour hOban)                 ;; Harbours
        (harbour hCastlebay)
        (harbour hCraignure)

        (container c1)                  ;; Containers
        (container c2)

        (route hOban hCastlebay)        ;; Routes (Treated as bi-directional)
        (route hOban hCraignure)

        (at fBoatyMcBoatFace hOban)     ;; Initial Locations
        (at c1 hCastlebay)
        (at c2 hCastlebay)
    )
    
    (:goal
        (and 
            (at fBoatyMcBoatFace hCraignure)
            (at c1 hCraignure)
            (at c2 hCraignure)
        )
    )
)