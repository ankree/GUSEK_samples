set Books;
set Friends;

param demand{Books, Friends} >=0;
param budget{Friends} >=0;

var Sell{Books, Friends} binary;

maximize income:
sum {f in Friends, b in Books} demand[b,f]*Sell[b,f];

s.t. OneBookOneBuyer{b in Books}:
sum {f in Friends} Sell[b,f] <= 1;

s.t. FriendBudgetLimit{f in Friends}:
sum{b in Books} demand[b,f]*Sell[b,f] <= budget[f];

data;

set Books := HarryPotter Operaciokutatas Szakacskonyv AKetTorony AgyuruSzovetsege KiralyVisszater Dune Alapitvany Algoritmusok AgathaChristie APalUtcaiFiuk;

set Friends := Anna Bela Cecil Denes Elemer Fanni;

param budget := 
  Anna    5000
  Bela    3000
  Cecil   8000
  Denes   7300
  Elemer  6000
  Fanni   4500;

param demand :          Anna  Bela  Cecil  Denes  Elemer  Fanni :=
  HarryPotter           2000  1500      0   1700    2000      0
  Operaciokutatas          0   500   6000      0    1000   4000
  Szakacskonyv          1000  1000   1000      0       0   1500
  AKetTorony               0  2500   3500   2000    2200      0
  AgyuruSzovetsege      3000  2500   3500   3000    3000   1000
  KiralyVisszater       3000  2500   3500   3300    3100   1200
  Dune                  1500     0   4000   2000    2500      0
  Alapitvany               0     0   3800   2100    2400    500
  Algoritmusok             0   500   5500      0    1500   3500
  AgathaChristie        2500  1500   1000   1200       0   2000
  APalUtcaiFiuk         1200  1200      0   1500    1000   1000;

end;