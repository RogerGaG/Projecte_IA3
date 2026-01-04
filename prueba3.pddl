(define (problem prueba-hotel-3)
  (:domain hotel)

  (:objects
    h1 h2 h3 - habitacio
    r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 - reserva
    d2 d3 d4 d9 d12 d14 d15 d17 d18 d22 d24 d27 d29 d30 - dia
  )

  (:init
    (= (val-dia d2) 2) (= (val-dia d3) 3) (= (val-dia d4) 4) (= (val-dia d9) 9) (= (val-dia d12) 12)
(= (val-dia d14) 14) (= (val-dia d15) 15) (= (val-dia d17) 17) (= (val-dia d18) 18) (= (val-dia d22) 22)
(= (val-dia d24) 24) (= (val-dia d27) 27) (= (val-dia d29) 29) (= (val-dia d30) 30)

    (= (capacitat h1) 1) (primera-de-su-tipo h1) (seguent h1 h2)
    (= (capacitat h2) 1)

    (= (capacitat h3) 4) (primera-de-su-tipo h3)

    (= (num_persona r1) 4) (= (inici r1) 30) (= (final r1) 30)
    (= (num_persona r2) 4) (= (inici r2) 17) (= (final r2) 18)
    (= (num_persona r3) 2) (= (inici r3) 18) (= (final r3) 27)
    (= (num_persona r4) 2) (= (inici r4) 24) (= (final r4) 29)
    (= (num_persona r5) 4) (= (inici r5) 3) (= (final r5) 3)
    (= (num_persona r6) 2) (= (inici r6) 14) (= (final r6) 15)
    (= (num_persona r7) 4) (= (inici r7) 3) (= (final r7) 9)
    (= (num_persona r8) 3) (= (inici r8) 12) (= (final r8) 22)
    (= (num_persona r9) 3) (= (inici r9) 15) (= (final r9) 15)
    (= (num_persona r10) 2) (= (inici r10) 2) (= (final r10) 4)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1) (servida r2) (servida r3) (servida r4) (servida r5)
      (servida r6) (servida r7) (servida r8) (servida r9) (servida r10)
    )
  )
  (:metric minimize (cost-total))
)
