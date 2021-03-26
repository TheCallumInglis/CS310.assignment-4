(define (domain fap2)
    (:requirements :negative-preconditions :disjunctive-preconditions)

    (:predicates 
        (ferry ?f)
        (holder ?h)
        (container ?c)
        (harbour ?h)
        
        (has ?f ?h)         ;; Ferry    "has"       holder
        (carrying ?h ?c)    ;; Holder   "carries"   container
        (at ?o ?h)          ;; Object   "at"        harbour
        (route ?a ?b)       ;; a        "to"        b
        (free ?h)           ;; Holder   "is free"
    )

    (:action sail
        :parameters (
            ?ferry
            ?currentHarbour 
            ?destinationHarbour 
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
            ?container
            ?harbour
            ?holder 
        )
        :precondition (
            and
                (harbour    ?harbour)
                (ferry      ?ferry)
                (holder     ?holder)
                (container  ?container)

                (at ?ferry      ?harbour)
                (at ?container  ?harbour)
                
                (free               ?holder)
                (has                ?ferry      ?holder)
                (not (carrying      ?holder     ?container))
        )
        :effect (
            and 
                (carrying ?holder ?container)
                
                (not (at ?container ?harbour))
                (not (free ?holder))
        )
    )
    
    (:action unload
        :parameters (
            ?ferry 
            ?container
            ?harbour
            ?holder
        )
        :precondition (
            and 
                (harbour    ?harbour)
                (ferry      ?ferry)
                (holder     ?holder)
                (container  ?container)
                
                
                (at         ?ferry      ?harbour)
                (not (at    ?container  ?harbour))
                    
                (not (free  ?holder))
                (has        ?ferry      ?holder)
                (carrying   ?holder     ?container)
        )
        :effect (
            and 
                (not (carrying ?holder ?container))
                
                (at ?container ?harbour)
                (free ?holder)
        )
    )
)