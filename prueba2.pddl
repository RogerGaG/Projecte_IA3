(define (problem prueba-hotel-2)
  (:domain hotel)

  (:objects
    h1 h2 h3 - habitacio
    r1 r2 r3 r4 r5 r6 r7 r8 r9 - reserva
    d1 d2 d3 d4 d5 d6 d7 d8 d9 d10 d11 d12 d13 d14 d15 d16 d17 d18 d19 d20 d21 d22 d23 d24 d25 d26 d27 d28 d29 d30 - dia
  )

  (:init
    (= (val-dia d1) 1)     (= (val-dia d2) 2)     (= (val-dia d3) 3)     (= (val-dia d4) 4)     (= (val-dia d5) 5)
    (= (val-dia d6) 6)     (= (val-dia d7) 7)     (= (val-dia d8) 8)     (= (val-dia d9) 9)     (= (val-dia d10) 10)
    (= (val-dia d11) 11)     (= (val-dia d12) 12)     (= (val-dia d13) 13)     (= (val-dia d14) 14)     (= (val-dia d15) 15)
    (= (val-dia d16) 16)     (= (val-dia d17) 17)     (= (val-dia d18) 18)     (= (val-dia d19) 19)     (= (val-dia d20) 20)
    (= (val-dia d21) 21)     (= (val-dia d22) 22)     (= (val-dia d23) 23)     (= (val-dia d24) 24)     (= (val-dia d25) 25)
    (= (val-dia d26) 26)     (= (val-dia d27) 27)     (= (val-dia d28) 28)     (= (val-dia d29) 29)     (= (val-dia d30) 30)

    (= (capacitat h3) 1) (primera-de-su-tipo h3)

    (= (capacitat h2) 3) (primera-de-su-tipo h2)

    (= (capacitat h1) 4) (primera-de-su-tipo h1)

    (= (num_persona r1) 1) (= (inici r1) 24) (= (final r1) 30)
    (= (num_persona r2) 4) (= (inici r2) 19) (= (final r2) 29)
    (= (num_persona r3) 1) (= (inici r3) 7) (= (final r3) 11)
    (= (num_persona r4) 1) (= (inici r4) 23) (= (final r4) 23)
    (= (num_persona r5) 4) (= (inici r5) 23) (= (final r5) 25)
    (= (num_persona r6) 1) (= (inici r6) 25) (= (final r6) 28)
    (= (num_persona r7) 1) (= (inici r7) 14) (= (final r7) 20)
    (= (num_persona r8) 3) (= (inici r8) 22) (= (final r8) 24)
    (= (num_persona r9) 2) (= (inici r9) 21) (= (final r9) 25)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1) (servida r2) (servida r3) (servida r4) (servida r5)
      (servida r6) (servida r7) (servida r8) (servida r9)
    )
  )
  (:metric minimize (cost-total))
)
