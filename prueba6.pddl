(define (problem prueba-hotel-6)
  (:domain hotel)

  (:objects
    h1 h2 h3 - habitacio
    r1 r2 r3 r4 - reserva
    d15 d16 d17 d25 d27 d28 d30 - dia
  )

  (:init
    (= (val-dia d15) 15) (= (val-dia d16) 16) (= (val-dia d17) 17) (= (val-dia d25) 25) (= (val-dia d27) 27)
(= (val-dia d28) 28) (= (val-dia d30) 30)

    (= (capacitat h2) 1) (primera-de-su-tipo h2) (seguent h2 h3)
    (= (capacitat h3) 1)

    (= (capacitat h1) 3) (primera-de-su-tipo h1)

    (= (num_persona r1) 1) (= (inici r1) 16) (= (final r1) 17)
    (= (num_persona r2) 1) (= (inici r2) 27) (= (final r2) 28)
    (= (num_persona r3) 3) (= (inici r3) 25) (= (final r3) 30)
    (= (num_persona r4) 4) (= (inici r4) 15) (= (final r4) 16)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1) (servida r2) (servida r3) (servida r4)
    )
  )
  (:metric minimize (cost-total))
)
