(define (problem prueba-hotel-5)
  (:domain hotel)

  (:objects
    h1 h2 h3 - habitacio
    r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 r13 r14 r15 r16 r17 r18 r19 r20 - reserva
    d1 d2 d3 d4 d5 d6 d7 d8 d9 d10 d11 d12 d13 d14 d15 d16 d17 d18 d19 d20 d21 d22 d23 d24 d25 d26 d27 d28 d29 d30 - dia
  )

  (:init
    (= (val-dia d1) 1)     (= (val-dia d2) 2)     (= (val-dia d3) 3)     (= (val-dia d4) 4)     (= (val-dia d5) 5)
    (= (val-dia d6) 6)     (= (val-dia d7) 7)     (= (val-dia d8) 8)     (= (val-dia d9) 9)     (= (val-dia d10) 10)
    (= (val-dia d11) 11)     (= (val-dia d12) 12)     (= (val-dia d13) 13)     (= (val-dia d14) 14)     (= (val-dia d15) 15)
    (= (val-dia d16) 16)     (= (val-dia d17) 17)     (= (val-dia d18) 18)     (= (val-dia d19) 19)     (= (val-dia d20) 20)
    (= (val-dia d21) 21)     (= (val-dia d22) 22)     (= (val-dia d23) 23)     (= (val-dia d24) 24)     (= (val-dia d25) 25)
    (= (val-dia d26) 26)     (= (val-dia d27) 27)     (= (val-dia d28) 28)     (= (val-dia d29) 29)     (= (val-dia d30) 30)

    (= (capacitat h1) 2) (primera-de-su-tipo h1) (seguent h1 h2)
    (= (capacitat h2) 2)

    (= (capacitat h3) 3) (primera-de-su-tipo h3)

    (= (num_persona r1) 1) (= (inici r1) 4) (= (final r1) 4)
    (= (num_persona r2) 3) (= (inici r2) 27) (= (final r2) 29)
    (= (num_persona r3) 3) (= (inici r3) 15) (= (final r3) 20)
    (= (num_persona r4) 1) (= (inici r4) 18) (= (final r4) 21)
    (= (num_persona r5) 3) (= (inici r5) 27) (= (final r5) 30)
    (= (num_persona r6) 1) (= (inici r6) 5) (= (final r6) 6)
    (= (num_persona r7) 3) (= (inici r7) 24) (= (final r7) 30)
    (= (num_persona r8) 1) (= (inici r8) 8) (= (final r8) 8)
    (= (num_persona r9) 1) (= (inici r9) 22) (= (final r9) 24)
    (= (num_persona r10) 4) (= (inici r10) 22) (= (final r10) 30)
    (= (num_persona r11) 1) (= (inici r11) 7) (= (final r11) 19)
    (= (num_persona r12) 2) (= (inici r12) 22) (= (final r12) 23)
    (= (num_persona r13) 2) (= (inici r13) 20) (= (final r13) 27)
    (= (num_persona r14) 2) (= (inici r14) 10) (= (final r14) 14)
    (= (num_persona r15) 2) (= (inici r15) 23) (= (final r15) 27)
    (= (num_persona r16) 1) (= (inici r16) 14) (= (final r16) 16)
    (= (num_persona r17) 4) (= (inici r17) 29) (= (final r17) 30)
    (= (num_persona r18) 1) (= (inici r18) 23) (= (final r18) 23)
    (= (num_persona r19) 2) (= (inici r19) 4) (= (final r19) 5)
    (= (num_persona r20) 3) (= (inici r20) 13) (= (final r20) 18)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1) (servida r2) (servida r3) (servida r4) (servida r5)
      (servida r6) (servida r7) (servida r8) (servida r9) (servida r10)
      (servida r11) (servida r12) (servida r13) (servida r14) (servida r15)
      (servida r16) (servida r17) (servida r18) (servida r19) (servida r20)
    )
  )
  (:metric minimize (cost-total))
)
