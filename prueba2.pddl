(define (problem prueba-hotel-2)
  (:domain hotel)

  (:objects
    h1 h2 - habitacio
    r1 r2 r3 r4 r5 - reserva
    d6 d7 d9 d10 d11 d15 d17 d21 d22 d23 - dia
  )

  (:init
    (= (val-dia d6) 6) (= (val-dia d7) 7) (= (val-dia d9) 9) (= (val-dia d10) 10) (= (val-dia d11) 11)
(= (val-dia d15) 15) (= (val-dia d17) 17) (= (val-dia d21) 21) (= (val-dia d22) 22) (= (val-dia d23) 23)

    (= (capacitat h2) 1) (primera-de-su-tipo h2)

    (= (capacitat h1) 2) (primera-de-su-tipo h1)

    (= (num_persona r1) 4) (= (inici r1) 17) (= (final r1) 23)
    (= (num_persona r2) 1) (= (inici r2) 11) (= (final r2) 21)
    (= (num_persona r3) 4) (= (inici r3) 6) (= (final r3) 22)
    (= (num_persona r4) 1) (= (inici r4) 9) (= (final r4) 15)
    (= (num_persona r5) 4) (= (inici r5) 7) (= (final r5) 10)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1) (servida r2) (servida r3) (servida r4) (servida r5)
    )
  )
  (:metric minimize (cost-total))
)
