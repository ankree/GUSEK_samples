
set GYARAK;
set EGYETEMEK;

param kapacitas{GYARAK};
param igeny{EGYETEMEK};
param koltseg{GYARAK, EGYETEMEK};


var x{i in GYARAK, j in EGYETEMEK} >= 0;


minimize osszkoltseg: sum{i in GYARAK, j in EGYETEMEK} koltseg[i,j] * x[i,j];




s.t. Kinalat{i in GYARAK}: sum{j in EGYETEMEK} x[i,j] <= kapacitas[i];


s.t. Kereslet{j in EGYETEMEK}: sum{i in GYARAK} x[i,j] = igeny[j];

data;



set GYARAK := S1 S2 S3 S4 S5;
set EGYETEMEK := E1 E2 E3 E4 E5 E6 E7 E8 E9 E10;

param kapacitas := 
  S1 150 S2 250 S3 200 S4 120 S5 180;

param igeny := 
  E1 100 E2 120 E3 90 E4 110 E5 80 E6 70 E7 85 E8 65 E9 95 E10 85;

param koltseg :
      E1 E2 E3 E4 E5 E6 E7 E8 E9 E10 :=
  S1   8  9 22 28 15 25  6 29 10 18
  S2   4  3 15 18 16 14 11 18  5 14
  S3  18 19 14  8 25  7 20 12 16 22
  S4  16 17 18 25  4 20 18 22 15  6
  S5  22 20 10  5 22 12 25  8 19 24;

end;