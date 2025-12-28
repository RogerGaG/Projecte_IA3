How to execute 
1.  cd to the directory 
2.  ./Metric-FF/ff -o domain.pddl -f problem.pddl (NO BUSCA L'OPTIM)
3.  ./Metric-FF/ff -o domain.pddl -f problem.pddl -O (OPTIM)
4. Si vols que utilitzi la mètrica però que no es quedi "pensant" eternament, la millor opció és la Cerca Voraç (Greedy Best-First Search).

Executa aquesta comanda: ./Metric-FF/ff -o domain.pddl -f problem.pddl -O -E -g 0 -h 1

Per què aquesta?

    -O: Activa el teu cost-total. Sense això, passarà de la mètrica.

    -E: Desactiva l'Enforced Hill Climbing (que sol fallar o donar resultats dolents amb costos no unitaris).

    -g 0 -h 1: Això fa que el planificador només miri l'heurística (el que falta per acabar). Ignora el cost acumulat fins al moment, la qual cosa accelera la cerca radicalment en problemes grans, sacrificant una mica d'optimitat per velocitat.
    
    
    
