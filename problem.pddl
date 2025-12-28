(define (problem prueba-hotel-1)
  (:domain hotel)

  (:objects
    h1 h2 h3 h4 h5 - habitacio
    r1 r2 r3 r4 r5 r6 r7 - reserva
    d1 d2 d3 d4 d5 d6 d7 d8 d9 d10 d11 d12 d13 d14 d15 d16 d17 d18 d19 d20 d21 d22 d23 d24 d25 d26 d27 d28 d29 d30 - dia
  )

  (:init
    (= (val-dia d1) 1) (= (val-dia d2) 2) (= (val-dia d3) 3) (= (val-dia d4) 4) (= (val-dia d5) 5)
    (= (val-dia d6) 6) (= (val-dia d7) 7) (= (val-dia d8) 8) (= (val-dia d9) 9) (= (val-dia d10) 10)
    (= (val-dia d11) 11) (= (val-dia d12) 12) (= (val-dia d13) 13) (= (val-dia d14) 14) (= (val-dia d15) 15)
    (= (val-dia d16) 16) (= (val-dia d17) 17) (= (val-dia d18) 18) (= (val-dia d19) 19) (= (val-dia d20) 20)
    (= (val-dia d21) 21) (= (val-dia d22) 22) (= (val-dia d23) 23) (= (val-dia d24) 24) (= (val-dia d25) 25)
    (= (val-dia d26) 26) (= (val-dia d27) 27) (= (val-dia d28) 28) (= (val-dia d29) 29) (= (val-dia d30) 30)

    (= (capacitat h1) 2) (= (capacitat h2) 4) (= (capacitat h3) 3) (= (capacitat h4) 4) (= (capacitat h5) 5)

    (= (num_persona r1) 2) (= (num_persona r2) 4) (= (num_persona r3) 1) 
    (= (num_persona r4) 4) (= (num_persona r5) 1) (= (num_persona r6) 3) (= (num_persona r7) 3)

    (= (inici r1) 5)  (= (final r1) 5)
    (= (inici r2) 27) (= (final r2) 30)
    (= (inici r3) 11) (= (final r3) 30)
    (= (inici r4) 10) (= (final r4) 23)
    (= (inici r5) 22) (= (final r5) 27)
    (= (inici r6) 14) (= (final r6) 23)
    (= (inici r7) 10) (= (final r7) 13)

    (= (reserves-assignades) 0)
    (= (desperdici h1) 0) 
    (= (desperdici h2) 0) 
    (= (desperdici h3) 0) 
    (= (desperdici h4) 0)
    (= (desperdici h5) 0)
    (= (habitacions-obertes) 0)
  )

  (:goal (and (servida r1) (servida r2) (servida r3) (servida r4) (servida r5) (servida r6) (servida r7)))

  (:metric maximize (+ (* 100 (reserves-assignades)) 
                       (+ (* -1 (desperdici h1)) 
                       (+ (* -1 (desperdici h2)) 
                       (+ (* -1 (desperdici h3)) 
                       (+ (* -1 (desperdici h5)) 
                       (+ (* -1 (desperdici h4)) (* -50 (habitacions-obertes)))))))))
)