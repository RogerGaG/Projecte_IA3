(define (domain hotel)
    (:requirements :strips :adl :typing :equality :fluents)

    (:predicates
        (servida ?r - reserva)
        (en ?r - reserva ?h - habitacio)
        (habitacio-utilitzada ?h - habitacio)
        (ocupada ?h - habitacio )
    )

    (:functions
        (capacitat ?h - habitacio)
        (num_persona ?r - reserva)
        (inici ?r - reserva)
        (final ?r - reserva)
        (desperdici ?h - habitacio)
        (habitacions-obertes)
        (reserves-assignades)
    )

    (:action asignar
        :parameters (?r - reserva ?h - habitacio)
        :precondition
            (and
                (not (servida ?r))
                (>= (capacitat ?h) (num_persona ?r))
                (forall (?r2 - reserva)
                    (imply
                        (and (servida ?r2) (en ?r2 ?h))
                        (or (> (inici ?r2) (final ?r))
                            (> (inici ?r) (final ?r2))
                        )
                    )
                )
            )
        :effect
            (and
                (servida ?r)
                (en ?r ?h)
                (increase (reserves-assignades) 1)
                (increase (desperdici ?h) (- (capacitat ?h) (num_persona ?r)))
                (when (not (habitacio-utilitzada ?h))
                      (and  (habitacio-utilitzada ?h)
                            (increase (habitacions-obertes) 1)
                      )
                )
            )
    )
)