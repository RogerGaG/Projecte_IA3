(define (problem prueba-hotel-9)
  (:domain hotel)

  (:objects
    h1 h2 h3 h4 h5 h6 h7 - habitacio
    r1 r2 r3 r4 r5 r6 r7 - reserva
    d1 d3 d11 d13 d17 d18 d21 d22 d27 d29 d30 - dia
  )

  (:init
    (= (val-dia d1) 1) (= (val-dia d3) 3) (= (val-dia d11) 11) (= (val-dia d13) 13) (= (val-dia d17) 17)
(= (val-dia d18) 18) (= (val-dia d21) 21) (= (val-dia d22) 22) (= (val-dia d27) 27) (= (val-dia d29) 29)
(= (val-dia d30) 30)

    (= (capacitat h4) 2) (primera-de-su-tipo h4) (seguent h4 h6)
    (= (capacitat h6) 2) (seguent h6 h7)
    (= (capacitat h7) 2)

    (= (capacitat h1) 3) (primera-de-su-tipo h1) (seguent h1 h2)
    (= (capacitat h2) 3) (seguent h2 h3)
    (= (capacitat h3) 3)

    (= (capacitat h5) 4) (primera-de-su-tipo h5)

    (= (num_persona r1) 2) (= (inici r1) 11) (= (final r1) 22)
    (= (num_persona r2) 1) (= (inici r2) 21) (= (final r2) 27)
    (= (num_persona r3) 4) (= (inici r3) 3) (= (final r3) 3)
    (= (num_persona r4) 4) (= (inici r4) 1) (= (final r4) 11)
    (= (num_persona r5) 2) (= (inici r5) 17) (= (final r5) 29)
    (= (num_persona r6) 1) (= (inici r6) 27) (= (final r6) 30)
    (= (num_persona r7) 3) (= (inici r7) 13) (= (final r7) 18)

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
