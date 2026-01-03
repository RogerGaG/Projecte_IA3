(define (problem prueba-hotel-3)
  (:domain hotel)

  (:objects
    h1 h2 h3 h4 h5 - habitacio
    r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 r13 r14 r15 - reserva
    d1 d2 d3 d4 d5 d6 d7 d8 d9 d10 d11 d12 d13 d14 d15 d16 d17 d18 d19 d20 d21 d22 d23 d24 d25 d26 d27 d28 d29 d30 - dia
  )

  (:init
    (= (val-dia d1) 1)     (= (val-dia d2) 2)     (= (val-dia d3) 3)     (= (val-dia d4) 4)     (= (val-dia d5) 5)
    (= (val-dia d6) 6)     (= (val-dia d7) 7)     (= (val-dia d8) 8)     (= (val-dia d9) 9)     (= (val-dia d10) 10)
    (= (val-dia d11) 11)     (= (val-dia d12) 12)     (= (val-dia d13) 13)     (= (val-dia d14) 14)     (= (val-dia d15) 15)
    (= (val-dia d16) 16)     (= (val-dia d17) 17)     (= (val-dia d18) 18)     (= (val-dia d19) 19)     (= (val-dia d20) 20)
    (= (val-dia d21) 21)     (= (val-dia d22) 22)     (= (val-dia d23) 23)     (= (val-dia d24) 24)     (= (val-dia d25) 25)
    (= (val-dia d26) 26)     (= (val-dia d27) 27)     (= (val-dia d28) 28)     (= (val-dia d29) 29)     (= (val-dia d30) 30)

    (= (capacitat h5) 1) (primera-de-su-tipo h5)

    (= (capacitat h1) 3) (primera-de-su-tipo h1) (seguent h1 h3)
    (= (capacitat h3) 3)

    (= (capacitat h2) 4) (primera-de-su-tipo h2) (seguent h2 h4)
    (= (capacitat h4) 4)

    (= (num_persona r1) 2) (= (inici r1) 13) (= (final r1) 13)
    (= (num_persona r2) 4) (= (inici r2) 30) (= (final r2) 30)
    (= (num_persona r3) 4) (= (inici r3) 22) (= (final r3) 30)
    (= (num_persona r4) 3) (= (inici r4) 6) (= (final r4) 10)
    (= (num_persona r5) 2) (= (inici r5) 4) (= (final r5) 14)
    (= (num_persona r6) 4) (= (inici r6) 18) (= (final r6) 24)
    (= (num_persona r7) 3) (= (inici r7) 6) (= (final r7) 11)
    (= (num_persona r8) 4) (= (inici r8) 20) (= (final r8) 22)
    (= (num_persona r9) 1) (= (inici r9) 5) (= (final r9) 15)
    (= (num_persona r10) 3) (= (inici r10) 24) (= (final r10) 27)
    (= (num_persona r11) 3) (= (inici r11) 23) (= (final r11) 23)
    (= (num_persona r12) 4) (= (inici r12) 23) (= (final r12) 26)
    (= (num_persona r13) 4) (= (inici r13) 14) (= (final r13) 24)
    (= (num_persona r14) 3) (= (inici r14) 21) (= (final r14) 22)
    (= (num_persona r15) 1) (= (inici r15) 7) (= (final r15) 11)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1) (servida r2) (servida r3) (servida r4) (servida r5)
      (servida r6) (servida r7) (servida r8) (servida r9) (servida r10)
      (servida r11) (servida r12) (servida r13) (servida r14) (servida r15)
    )
  )
  (:metric minimize (cost-total))
)
