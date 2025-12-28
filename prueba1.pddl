(define (problem prueba-hotel-1)
  (:domain hotel)

  (:objects
    h1 h2 h3 - habitacio
    r1 r2 r3 r4 r5 r6 - reserva
    d1 d2 d3 d4 d5 d6 d7 d8 d9 d10 d11 d12 d13 d14 d15 d16 d17 d18 d19 d20 d21 d22 d23 d24 d25 d26 d27 d28 d29 d30 - dia
  )

  (:init
    (= (val-dia d1) 1)
    (= (val-dia d2) 2)
    (= (val-dia d3) 3)
    (= (val-dia d4) 4)
    (= (val-dia d5) 5)
    (= (val-dia d6) 6)
    (= (val-dia d7) 7)
    (= (val-dia d8) 8)
    (= (val-dia d9) 9)
    (= (val-dia d10) 10)
    (= (val-dia d11) 11)
    (= (val-dia d12) 12)
    (= (val-dia d13) 13)
    (= (val-dia d14) 14)
    (= (val-dia d15) 15)
    (= (val-dia d16) 16)
    (= (val-dia d17) 17)
    (= (val-dia d18) 18)
    (= (val-dia d19) 19)
    (= (val-dia d20) 20)
    (= (val-dia d21) 21)
    (= (val-dia d22) 22)
    (= (val-dia d23) 23)
    (= (val-dia d24) 24)
    (= (val-dia d25) 25)
    (= (val-dia d26) 26)
    (= (val-dia d27) 27)
    (= (val-dia d28) 28)
    (= (val-dia d29) 29)
    (= (val-dia d30) 30)

    (= (capacitat h1) 3)
    (= (capacitat h2) 2)
    (= (capacitat h3) 2)

    (= (num_persona r1) 1)
    (= (num_persona r2) 4)
    (= (num_persona r3) 1)
    (= (num_persona r4) 3)
    (= (num_persona r5) 2)
    (= (num_persona r6) 3)

    (= (inici r1) 6)  (= (final r1) 7)
    (= (inici r2) 6)  (= (final r2) 9)
    (= (inici r3) 28)  (= (final r3) 28)
    (= (inici r4) 30)  (= (final r4) 30)
    (= (inici r5) 17)  (= (final r5) 18)
    (= (inici r6) 17)  (= (final r6) 17)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1)
      (servida r2)
      (servida r3)
      (servida r4)
      (servida r5)
      (servida r6)
    )
  )
  (:metric minimize (cost-total))
)
