(define (problem prueba-hotel-7)
  (:domain hotel)

  (:objects
    h1 h2 h3 h4 h5 h6 - habitacio
    r1 r2 r3 r4 r5 r6 r7 - reserva
    d2 d4 d6 d11 d13 d15 d17 d20 d21 d25 d29 d30 - dia
  )

  (:init
    (= (val-dia d2) 2) (= (val-dia d4) 4) (= (val-dia d6) 6) (= (val-dia d11) 11) (= (val-dia d13) 13)
(= (val-dia d15) 15) (= (val-dia d17) 17) (= (val-dia d20) 20) (= (val-dia d21) 21) (= (val-dia d25) 25)
(= (val-dia d29) 29) (= (val-dia d30) 30)

    (= (capacitat h3) 1) (primera-de-su-tipo h3) (seguent h3 h4)
    (= (capacitat h4) 1) (seguent h4 h6)
    (= (capacitat h6) 1)

    (= (capacitat h1) 2) (primera-de-su-tipo h1) (seguent h1 h2)
    (= (capacitat h2) 2)

    (= (capacitat h5) 4) (primera-de-su-tipo h5)

    (= (num_persona r1) 2) (= (inici r1) 11) (= (final r1) 13)
    (= (num_persona r2) 1) (= (inici r2) 29) (= (final r2) 30)
    (= (num_persona r3) 1) (= (inici r3) 2) (= (final r3) 6)
    (= (num_persona r4) 4) (= (inici r4) 2) (= (final r4) 4)
    (= (num_persona r5) 2) (= (inici r5) 20) (= (final r5) 25)
    (= (num_persona r6) 4) (= (inici r6) 11) (= (final r6) 15)
    (= (num_persona r7) 2) (= (inici r7) 17) (= (final r7) 21)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1) (servida r2) (servida r3) (servida r4) (servida r5)
      (servida r6) (servida r7)
    )
  )
  (:metric minimize (cost-total))
)
