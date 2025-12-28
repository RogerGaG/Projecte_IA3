(define (domain hotel)
  (:requirements :strips :adl :typing :equality :fluents)
  (:types habitacio reserva dia)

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
    (val-dia ?d - dia)
    (cost-total) ;; Centralitzem tota l'optimització aquí
  )

  (:action assignar
    :parameters (?r - reserva ?h - habitacio)
    :precondition (and 
        (not (servida ?r))
        (>= (capacitat ?h) (num_persona ?r))
        (forall (?d - dia)
          (imply (and (>= (val-dia ?d) (inici ?r)) (<= (val-dia ?d) (final ?r)))
                 (not (ocupada ?h ?d))))
    )
    :effect (and
        (servida ?r)
        (en ?r ?h)
        ;; COST PER ASSIGNAR: desperdici + (possiblement) obrir habitació
        (increase (cost-total) (- (capacitat ?h) (num_persona ?r)))
        (when (not (habitacio-utilitzada ?h))
              (and (habitacio-utilitzada ?h)
                   (increase (cost-total) 50))) ;; Cost d'obrir l'habitació
        (forall (?d - dia)
          (when (and (>= (val-dia ?d) (inici ?r)) (<= (val-dia ?d) (final ?r)))
                (ocupada ?h ?d)))
    )
  )

  (:action descartar-reserva
    :parameters (?r - reserva)
    :precondition (not (servida ?r))
    :effect (and 
        (servida ?r)
        (increase (cost-total) 100) ;; PENALITZACIÓ alta per no assignar
    )
  )
)