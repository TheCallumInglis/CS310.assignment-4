(define (problem A4P2)
    (:domain fap2)

    (:objects
        fBoatyMcBoatFace
        hOban hCastlebay hCraignure
        c1 c2
        h1 h2
    )
    
    (:init
        (ferry fBoatyMcBoatFace)        ;; Ferry

        (harbour hOban)                 ;; Harbours
        (harbour hCastlebay)
        (harbour hCraignure)

        (container c1)                  ;; Containers
        (container c2)
        
        (holder h1) (free h1)           ;; Things that hold containers
        (holder h2) (free h2)
        
        (route hOban hCastlebay)        ;; Routes (Treated as bi-directional)
        (route hOban hCraignure)

        (at fBoatyMcBoatFace hOban)     ;; Initial Locations
        (at c1 hCastlebay)
        (at c2 hCastlebay)
        
        (has fBoatyMcBoatFace h1)       ;; Ferry has holders
        (has fBoatyMcBoatFace h2)
    )
    
    (:goal
        (and 
            (at c1 hCraignure)
            (at c2 hCraignure)
        )
    )
)