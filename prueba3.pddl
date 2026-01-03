(define (problem prueba-hotel-3)
  (:domain hotel)

  (:objects
    h1 h2 h3 h4 h5 - habitacio
    r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 r13 r14 r15 - reserva
    d1 d2 d3 d4 d5 d6 d7 d8 d9 d10 d11 d12 d13 d14 d15 d16 d17 d18 d19 d20 d21 d22 d23 d24 d25 d26 d27 d28 d29 d30 - dia
  )

  (:init
    ;; --- Valor dels dies ---
    (= (val-dia d1) 1) (= (val-dia d2) 2) (= (val-dia d3) 3) (= (val-dia d4) 4) (= (val-dia d5) 5)
    (= (val-dia d6) 6) (= (val-dia d7) 7) (= (val-dia d8) 8) (= (val-dia d9) 9) (= (val-dia d10) 10)
    (= (val-dia d11) 11) (= (val-dia d12) 12) (= (val-dia d13) 13) (= (val-dia d14) 14) (= (val-dia d15) 15)
    (= (val-dia d16) 16) (= (val-dia d17) 17) (= (val-dia d18) 18) (= (val-dia d19) 19) (= (val-dia d20) 20)
    (= (val-dia d21) 21) (= (val-dia d22) 22) (= (val-dia d23) 23) (= (val-dia d24) 24) (= (val-dia d25) 25)
    (= (val-dia d26) 26) (= (val-dia d27) 27) (= (val-dia d28) 28) (= (val-dia d29) 29) (= (val-dia d30) 30)

    ;; --- Habitacions i la seva jerarquia (Rotura de Simetria) ---
    (= (capacitat h1) 1) (primera-de-su-tipo h1) (seguent h1 h2)
    (= (capacitat h2) 1) (seguent h2 h3)
    (= (capacitat h3) 1) (seguent h3 h4)
    (= (capacitat h4) 1)
    
    (= (capacitat h5) 2) (primera-de-su-tipo h5)

    ;; --- Reserves ---
    (= (num_persona r1) 1) (= (inici r1) 24) (= (final r1) 26)
    (= (num_persona r2) 4) (= (inici r2) 12) (= (final r2) 16)
    (= (num_persona r3) 2) (= (inici r3) 25) (= (final r3) 27)
    (= (num_persona r4) 4) (= (inici r4) 2)  (= (final r4) 2)
    (= (num_persona r5) 2) (= (inici r5) 20) (= (final r5) 25)
    (= (num_persona r6) 2) (= (inici r6) 15) (= (final r6) 18)
    (= (num_persona r7) 3) (= (inici r7) 27) (= (final r7) 27)
    (= (num_persona r8) 1) (= (inici r8) 2)  (= (final r8) 3)
    (= (num_persona r9) 1) (= (inici r9) 17) (= (final r9) 18)
    (= (num_persona r10) 2) (= (inici r10) 13) (= (final r10) 16)
    (= (num_persona r11) 2) (= (inici r11) 2)  (= (final r11) 3)
    (= (num_persona r12) 4) (= (inici r12) 12) (= (final r12) 13)
    (= (num_persona r13) 3) (= (inici r13) 15) (= (final r13) 19)
    (= (num_persona r14) 1) (= (inici r14) 28) (= (final r14) 30)
    (= (num_persona r15) 3) (= (inici r15) 15) (= (final r15) 18)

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