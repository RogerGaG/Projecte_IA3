(define (domain hotel)
  (:requirements :strips :adl :typing :equality :fluents)

  (:types habitacio reserva dia) ; Added 'dia' here

  (:predicates
    (servida ?r - reserva)
    (en ?r - reserva ?h - habitacio)
    (habitacio-utilitzada ?h - habitacio)
    (ocupada ?h - habitacio ?d - dia)
  )

  (:functions
    (capacitat ?h - habitacio)
    (num_persona ?r - reserva)
    (inici ?r - reserva)
    (final ?r - reserva)
    (desperdici ?h - habitacio)
    (habitacions-obertes)
    (reserves-assignades)
    (val-dia ?d - dia) 
  )

  (:action asignar
    :parameters (?r - reserva ?h - habitacio)
    :precondition
      (and
        (not (servida ?r))
        (>= (capacitat ?h) (num_persona ?r))
        (forall (?d - dia)
          (imply (and (>= (val-dia ?d) (inici ?r)) (<= (val-dia ?d) (final ?r)))
                 (not (ocupada ?h ?d)))
        )
      )
    :effect
      (and
        (servida ?r)
        (en ?r ?h)
        (increase (reserves-assignades) 1)
        (increase (desperdici ?h) (- (capacitat ?h) (num_persona ?r)))
        (when (not (habitacio-utilitzada ?h))
              (and (habitacio-utilitzada ?h)
                   (increase (habitacions-obertes) 1)))
        (forall (?d - dia)
          (when (and (>= (val-dia ?d) (inici ?r)) (<= (val-dia ?d) (final ?r)))
                (ocupada ?h ?d))
        )
      )
  )
)