(define (problem A4P1)
    (:domain fap1)

    (:objects 
        fBoatyMcBoatFace
        hOban hCastlebay hCraignure
        c1 c2
    )
    
    (:init
        (ferry fBoatyMcBoatFace)
        (harbour hOban)
        (harbour hCastlebay)
        (harbour hCraignure)
        (container c1)
        (container c2)
        (route hOban hCastlebay)
        (route hOban hCraignure)
        (at fBoatyMcBoatFace hOban)
        (at c1 hCastlebay)
        (at c2 hCastlebay)
    )
    
    (:goal
        (and 
            (at fBoatyMcBoatFace hCastlebay)
            (at c1 hCastlebay)
            (at c1 hCastlebay)
        )
    )

)