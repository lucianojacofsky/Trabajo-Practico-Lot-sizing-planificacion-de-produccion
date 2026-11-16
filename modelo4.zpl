set P := {1..5};
set T := {1..24};
set T0 := {0..24};

param d[P*T] := read "demanda.dat" as "<1n,2n> 3n";

var k[P*T] integer >= 0 <= 12;
var s[P*T0] >= 0;
var q[P*T] integer >= 0;
var z[P*T] binary;

minimize costo:
    sum <p,t> in P*T : (3700*k[p,t] + 540*q[p,t]);

subto stock_inicial:
    forall <p> in P : s[p,0] == 0;

subto balance:
    forall <p,t> in P*T : s[p,t-1] + 10*k[p,t] + q[p,t] - d[p,t] == s[p,t];

subto deposito:
    forall <t> in T : sum <p> in P : s[p,t] <= 900;

subto capacidad_total:
    forall <t> in T : sum <p> in P : 10*k[p,t] <= 300;

subto terc_maxima:
    forall <t> in T : sum <p> in P : q[p,t] <= 200;

subto terc_minima:
    forall <p,t> in P*T : q[p,t] >= 20*z[p,t];

subto terc_activa:
    forall <p,t> in P*T : q[p,t] <= 200*z[p,t];
