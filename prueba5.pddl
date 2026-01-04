(define (problem prueba-hotel-5)
  (:domain hotel)

  (:objects
    h1 h2 - habitacio
    r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 - reserva
    d1 d2 d4 d6 d7 d9 d11 d12 d14 d22 d25 d26 d27 d29 d30 - dia
  )

  (:init
    (= (val-dia d1) 1) (= (val-dia d2) 2) (= (val-dia d4) 4) (= (val-dia d6) 6) (= (val-dia d7) 7)
(= (val-dia d9) 9) (= (val-dia d11) 11) (= (val-dia d12) 12) (= (val-dia d14) 14) (= (val-dia d22) 22)
(= (val-dia d25) 25) (= (val-dia d26) 26) (= (val-dia d27) 27) (= (val-dia d29) 29) (= (val-dia d30) 30)

    (= (capacitat h1) 4) (primera-de-su-tipo h1) (seguent h1 h2)
    (= (capacitat h2) 4)

    (= (num_persona r1) 3) (= (inici r1) 30) (= (final r1) 30)
    (= (num_persona r2) 4) (= (inici r2) 29) (= (final r2) 30)
    (= (num_persona r3) 3) (= (inici r3) 1) (= (final r3) 9)
    (= (num_persona r4) 1) (= (inici r4) 2) (= (final r4) 2)
    (= (num_persona r5) 3) (= (inici r5) 14) (= (final r5) 26)
    (= (num_persona r6) 3) (= (inici r6) 6) (= (final r6) 7)
    (= (num_persona r7) 1) (= (inici r7) 1) (= (final r7) 1)
    (= (num_persona r8) 2) (= (inici r8) 14) (= (final r8) 26)
    (= (num_persona r9) 4) (= (inici r9) 27) (= (final r9) 30)
    (= (num_persona r10) 2) (= (inici r10) 25) (= (final r10) 30)
    (= (num_persona r11) 4) (= (inici r11) 4) (= (final r11) 12)
    (= (num_persona r12) 3) (= (inici r12) 11) (= (final r12) 22)

    (= (cost-total) 0)
  )

  (:goal
    (and
      (servida r1) (servida r2) (servida r3) (servida r4) (servida r5)
      (servida r6) (servida r7) (servida r8) (servida r9) (servida r10)
      (servida r11) (servida r12)
    )
  )
  (:metric minimize (cost-total))
)
