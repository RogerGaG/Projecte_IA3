(define (problem prueba-hotel-1)
  (:domain hotel)

  (:objects
    h1 - habitacio
    r1 r2 - reserva
    d20 d22 d24 - dia
  )

  (:init
    (= (val-dia d20) 20) (= (val-dia d22) 22) (= (val-dia d24) 24)

    (= (capacitat h1) 2) (primera-de-su-tipo h1)

    (= (num_persona r1) 1) (= (inici r1) 20) (= (final r1) 22)
    (= (num_persona r2) 2) (= (inici r2) 24) (= (final r2) 24)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1) (servida r2)
    )
  )
  (:metric minimize (cost-total))
)
