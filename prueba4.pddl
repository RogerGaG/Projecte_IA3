(define (problem prueba-hotel-4)
  (:domain hotel)

  (:objects
    h1 - habitacio
    r1 r2 r3 r4 r5 - reserva
    d2 d9 d10 d11 d17 d18 d19 - dia
  )

  (:init
    (= (val-dia d2) 2) (= (val-dia d9) 9) (= (val-dia d10) 10) (= (val-dia d11) 11) (= (val-dia d17) 17)
(= (val-dia d18) 18) (= (val-dia d19) 19)

    (= (capacitat h1) 3) (primera-de-su-tipo h1)

    (= (num_persona r1) 2) (= (inici r1) 10) (= (final r1) 10)
    (= (num_persona r2) 3) (= (inici r2) 18) (= (final r2) 19)
    (= (num_persona r3) 4) (= (inici r3) 2) (= (final r3) 9)
    (= (num_persona r4) 2) (= (inici r4) 11) (= (final r4) 17)
    (= (num_persona r5) 3) (= (inici r5) 18) (= (final r5) 19)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1) (servida r2) (servida r3) (servida r4) (servida r5)
    )
  )
  (:metric minimize (cost-total))
)
