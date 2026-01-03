(define (problem prueba-hotel-9)
  (:domain hotel)

  (:objects
    h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 - habitacio
    r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 - reserva
    d1 d2 d3 d4 d5 d6 d7 d8 d9 d10 d11 d12 d13 d14 d15 d16 d17 d18 d19 d20 d21 d22 d23 d24 d25 d26 d27 d28 d29 d30 - dia
  )

  (:init
    ;; --- Valor dels dies (1 a 30) ---
    (= (val-dia d1) 1) (= (val-dia d2) 2) (= (val-dia d3) 3) (= (val-dia d4) 4) (= (val-dia d5) 5)
    (= (val-dia d6) 6) (= (val-dia d7) 7) (= (val-dia d8) 8) (= (val-dia d9) 9) (= (val-dia d10) 10)
    (= (val-dia d11) 11) (= (val-dia d12) 12) (= (val-dia d13) 13) (= (val-dia d14) 14) (= (val-dia d15) 15)
    (= (val-dia d16) 16) (= (val-dia d17) 17) (= (val-dia d18) 18) (= (val-dia d19) 19) (= (val-dia d20) 20)
    (= (val-dia d21) 21) (= (val-dia d22) 22) (= (val-dia d23) 23) (= (val-dia d24) 24) (= (val-dia d25) 25)
    (= (val-dia d26) 26) (= (val-dia d27) 27) (= (val-dia d28) 28) (= (val-dia d29) 29) (= (val-dia d30) 30)

    ;; --- Jerarquia d'Habitacions per Capacitat (Optimització) ---
    
    ;; Capacitat 1: h7, h10
    (= (capacitat h7) 1) (primera-de-su-tipo h7) (seguent h7 h10)
    (= (capacitat h10) 1)

    ;; Capacitat 2: h3, h6
    (= (capacitat h3) 2) (primera-de-su-tipo h3) (seguent h3 h6)
    (= (capacitat h6) 2)

    ;; Capacitat 3: h1, h4, h5, h8, h9
    (= (capacitat h1) 3) (primera-de-su-tipo h1) (seguent h1 h4)
    (= (capacitat h4) 3) (seguent h4 h5)
    (= (capacitat h5) 3) (seguent h5 h8)
    (= (capacitat h8) 3) (seguent h8 h9)
    (= (capacitat h9) 3)

    ;; Capacitat 4: h2
    (= (capacitat h2) 4) (primera-de-su-tipo h2)

    ;; --- Reserves amb les teves noves dates ---
    (= (num_persona r1) 2) (= (inici r1) 25) (= (final r1) 28)
    (= (num_persona r2) 3) (= (inici r2) 11) (= (final r2) 13)
    (= (num_persona r3) 2) (= (inici r3) 24) (= (final r3) 29)
    (= (num_persona r4) 2) (= (inici r4) 6)  (= (final r4) 6)
    (= (num_persona r5) 3) (= (inici r5) 28) (= (final r5) 29)
    (= (num_persona r6) 1) (= (inici r6) 1)  (= (final r6) 7)
    (= (num_persona r7) 4) (= (inici r7) 23) (= (final r7) 26)
    (= (num_persona r8) 1) (= (inici r8) 18) (= (final r8) 22)
    (= (num_persona r9) 4) (= (inici r9) 12) (= (final r9) 14)
    (= (num_persona r10) 2) (= (inici r10) 30) (= (final r10) 30)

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