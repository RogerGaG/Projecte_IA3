(define (domain hotel)
  (:requirements :strips :adl :typing :equality :fluents)
  (:types habitacio reserva dia)

  (:predicates
    (servida ?r - reserva)
    (en ?r - reserva ?h - habitacio)
    (ocupada ?h - habitacio ?d - dia)
    (habitacio-utilitzada ?h - habitacio) ;; Necessari per a la simetria
    (seguent ?h1 ?h2 - habitacio)
    (primera-de-su-tipo ?h - habitacio)
  )

  (:functions
    (capacitat ?h - habitacio)
    (num_persona ?r - reserva)
    (inici ?r - reserva)
    (final ?r - reserva)
    (val-dia ?d - dia)
  )

  (:action assignar
    :parameters (?r - reserva ?h - habitacio)
    :precondition (and 
        (not (servida ?r))
        (>= (capacitat ?h) (num_persona ?r))

        (or 
            (habitacio-utilitzada ?h)
            (primera-de-su-tipo ?h)
            (exists (?h_prev - habitacio) (and (seguent ?h_prev ?h) (habitacio-utilitzada ?h_prev)))
        )

        (forall (?d - dia)
          (imply (and (>= (val-dia ?d) (inici ?r)) (<= (val-dia ?d) (final ?r)))
                 (not (ocupada ?h ?d))))
    )
    :effect (and
        (servida ?r)
        (en ?r ?h)
        (habitacio-utilitzada ?h)
        (forall (?d - dia)
          (when (and (>= (val-dia ?d) (inici ?r)) (<= (val-dia ?d) (final ?r)))
                (ocupada ?h ?d)))
    )
  )
)