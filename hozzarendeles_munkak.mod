set CEGEK;
set MUNKAK;

var x{CEGEK, MUNKAK} binary;

param ar{CEGEK, MUNKAK};

minimize Osszkoltseg:
    sum{i in CEGEK, j in MUNKAK} ar[i,j] * x[i,j];


s.t. MunkaLefedes{j in MUNKAK}:
    sum{i in CEGEK} x[i,j] = 1;


s.t. CegKapacitas{i in CEGEK}:
    sum{j in MUNKAK} x[i,j] <= 1;


data;

set CEGEK := A_Kft B_Kft C_Kft D_Kft E_Kft;

set MUNKAK := Acsmunka Alapasas Falazas Vakolas Villanyszereles;

param ar:
            Acsmunka  Alapasas  Falazas  Vakolas  Villanyszereles :=
  A_Kft        450       120       300      200         180
  B_Kft        400       150       280      180         200
  C_Kft        420       110       320      210         150
  D_Kft        460       130       250      190         170
  E_Kft        410       140       290      170         190;

end;