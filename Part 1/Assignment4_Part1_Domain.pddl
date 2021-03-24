(define (domain fap1)

    (:predicates 
        (harbour ?h)
        (container ?c)
        (ferry ?f)
        (at ?o ?l)
        (carrying ?f ?c)
        (route ?a ?b)
    )
    
    (:action sail
        :parameters (
            ?ferry
            ?currentHarbour ?destinationHarbour 
        )
        :precondition (
            and 
                (ferry ?ferry)
                (harbour ?currentHarbour) 
                (harbour ?destinationHarbour)
                (at ?ferry ?currentHarbour)

                (or
                    (route ?currentHarbour ?destinationHarbour) ;; Bi-Directional sailing
                    (route ?destinationHarbour ?currentHarbour)
                )
                
        )
        :effect (
            and 
                (not (at ?ferry ?currentHarbour))
                (at ?ferry ?destinationHarbour)
        )
    )
    
    (:action load
        :parameters (
            ?ferry 
            ?harbour
            ?container
        )
        :precondition (
            and
                (ferry ?ferry)
                (harbour ?harbour)
                (container ?container)
                
                (at ?ferry ?harbour)
                (at ?container ?harbour)
                
                (not (carrying ?ferry ?container))
        )
        :effect (
            and 
                (carrying ?ferry ?container)
                (not (at ?container ?harbour))
        )
    )
    
    (:action unload
        :parameters (
            ?ferry 
            ?harbour
            ?container
        )
        :precondition (
            and 
                (ferry ?ferry)
                (harbour ?harbour)
                (container ?container)
                
                (at ?ferry ?harbour)
                (not (at ?container ?harbour))
                    
                (carrying ?ferry ?container)
        )
        :effect (
            and 
                (not (carrying ?ferry ?container))
                (at ?container ?harbour)
        )
    )
)