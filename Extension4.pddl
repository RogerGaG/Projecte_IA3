(define (domain hotel)
  (:requirements :strips :adl :typing :equality :fluents)
  (:types habitacio reserva dia)

  (:predicates
    (servida ?r - reserva)
    (en ?r - reserva ?h - habitacio)
    (habitacio-utilitzada ?h - habitacio)
    (ocupada ?h - habitacio ?d - dia)
    ;; Predicats per a l'optimització (Symmetry Breaking)
    (seguent ?h1 ?h2 - habitacio)
    (primera-de-su-tipo ?h - habitacio)
  )

  (:functions
    (capacitat ?h - habitacio)
    (num_persona ?r - reserva)
    (inici ?r - reserva)
    (final ?r - reserva)
    (val-dia ?d - dia)
    (cost-total)
  )

  (:action assignar
    :parameters (?r - reserva ?h - habitacio)
    :precondition (and 
        (not (servida ?r))
        (>= (capacitat ?h) (num_persona ?r))
        
        (or 
            (habitacio-utilitzada ?h)
            (primera-de-su-tipo ?h)
            (exists (?h_prev - habitacio) 
                (and (seguent ?h_prev ?h) (habitacio-utilitzada ?h_prev))
            )
        )

        (forall (?d - dia)
          (imply (and (>= (val-dia ?d) (inici ?r)) (<= (val-dia ?d) (final ?r)))
                 (not (ocupada ?h ?d))))
    )
    :effect (and
        (servida ?r)
        (en ?r ?h)
        (forall (?d - dia)
          (when (and (>= (val-dia ?d) (inici ?r)) (<= (val-dia ?d) (final ?r)))
                (ocupada ?h ?d)))
        
        (when (= (- (capacitat ?h) (num_persona ?r)) 1) (increase (cost-total) 10))
        (when (= (- (capacitat ?h) (num_persona ?r)) 2) (increase (cost-total) 20))
        (when (= (- (capacitat ?h) (num_persona ?r)) 3) (increase (cost-total) 30))
        (when (>= (- (capacitat ?h) (num_persona ?r)) 4) (increase (cost-total) 80))

        (when (not (habitacio-utilitzada ?h))
            (and (habitacio-utilitzada ?h) (increase (cost-total) 200))
        )
        
        (increase (cost-total) 1)
    )
  )

  (:action descartar-reserva
    :parameters (?r - reserva)
    :precondition (not (servida ?r))
    :effect (and
        (servida ?r)
        (increase (cost-total) 1000) ;; Cost alt però no extrem
    )
  )
)