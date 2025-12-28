(define (problem hotel-problem)
  (:domain hotel)

  (:objects
    h1 h2 h3 - habitacio
    r1 r2 r3 r4 - reserva
  )

  (:init
    ;; Capacitats
    (= (capacitat h1) 2)
    (= (capacitat h2) 3)
    (= (capacitat h3) 4)

    ;; Persones per reserva
    (= (num_persona r1) 2)
    (= (num_persona r2) 3)
    (= (num_persona r3) 1)
    (= (num_persona r4) 4)

    ;; Dies d'inici i final
    (= (inici r1) 1)  (= (final r1) 3)
    (= (inici r2) 2)  (= (final r2) 7)
    (= (inici r3) 6)  (= (final r3) 6)
    (= (inici r4) 5)  (= (final r4) 10)

    ;; Inicialització metriques
    (= (reserves-assignades) 0)
    (= (desperdici h1) 0)
    (= (desperdici h2) 0)
    (= (desperdici h3) 0)
    (= (habitacions-obertes) 0)
  )

  (:goal
    (and
      (servida r1)
      (servida r2)
      (servida r3)
      (servida r4)
    )
  )

  (:metric maximize
    (+ 
      (+ 
        (+ 
           (+ (* 100 (reserves-assignades))
              (* -1 (desperdici h1)))
           (* -1 (desperdici h2)))
        (* -1 (desperdici h3)))
      (* -50 (habitacions-obertes)))
  )
)