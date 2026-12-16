/* Données d'exemple (la base ESS 2008 d'origine n'est pas dans le dépôt) */
data ess;
input hinctnta TXAUTEF SMDFSLV EARNPEN INSFBEN TXEARN pspwght;
datalines;
6 9 3 2 2 2 1.8783
2 1 4 1 2 1 0.4675
7 4 3 1 3 3 1.1641
10 7 3 2 8 1 2.1059
10 3 2 1 2 3 1.9452
5 4 5 3 4 1 0.9553
3 6 4 1 8 1 1.0703
9 4 4 1 5 1 1.2935
9 5 1 2 4 2 1.0508
4 0 3 2 4 2 1.3454
6 6 5 1 3 2 1.3215
3 10 5 2 4 1 2.1316
2 9 1 3 2 1 1.294
8 4 3 2 1 3 1.5955
1 8 8 1 5 2 1.6899
6 1 5 3 1 1 0.6108
1 2 5 3 3 1 1.1037
8 5 1 2 3 3 0.9001
3 5 3 2 4 3 1.6289
7 3 5 2 1 3 0.8175
4 0 1 8 4 3 0.8729
1 9 4 3 2 1 1.4194
3 10 5 2 2 2 2.0192
9 3 3 1 3 2 1.2667
7 3 2 2 2 2 0.6921
6 3 4 1 4 3 1.3659
6 1 3 8 2 1 1.0772
5 0 5 3 1 2 0.6076
8 7 1 2 5 2 0.6594
6 5 1 8 1 3 0.4416
9 1 5 3 3 1 1.7647
5 5 4 3 2 3 1.0403
4 88 3 7 2 3 1.5456
10 1 3 8 3 3 1.846
4 77 1 3 1 1 1.8222
8 5 2 3 5 3 1.205
6 1 3 1 4 1 1.2461
6 2 1 1 5 1 1.2631
6 5 4 1 2 2 2.0002
7 10 3 7 3 2 1.1225
2 10 1 3 1 3 1.4635
8 9 5 8 5 2 1.5831
6 9 3 3 5 1 0.4256
2 77 5 1 2 1 0.4504
4 7 2 1 4 3 0.8669
7 8 2 3 2 2 1.5925
9 4 2 3 3 3 1.3423
1 6 1 1 1 4 1.8385
3 9 1 1 4 3 0.5112
9 77 3 2 4 3 0.5023
4 6 2 7 4 3 1.2139
1 4 5 3 5 3 1.491
4 6 5 3 3 4 1.2605
4 77 4 3 2 2 0.6468
2 3 5 3 3 2 0.8331
2 2 5 7 4 4 0.678
6 9 4 3 5 1 1.744
2 3 1 3 3 3 1.6714
9 3 1 1 2 3 0.9733
6 1 1 3 5 2 1.6657
7 10 2 1 5 3 2.1294
2 3 4 2 4 2 0.4713
3 6 5 8 4 2 1.8742
5 3 5 3 2 1 1.2903
6 5 4 1 1 1 2.0115
5 1 8 2 4 2 1.4947
4 4 4 8 4 2 0.4208
9 4 4 1 5 1 1.3484
4 7 1 2 2 3 0.7632
5 8 2 7 2 2 1.2022
3 6 2 7 1 2 0.4665
1 10 3 1 2 2 0.8422
8 6 8 1 1 3 1.9023
7 10 5 3 2 1 1.0169
3 3 2 1 5 1 0.5273
5 5 1 1 3 2 1.9143
9 7 5 1 5 1 1.227
3 6 5 1 4 3 2.1312
9 9 3 1 5 1 1.0419
1 10 3 2 1 2 1.305
;
run;

data ess;
set ess;
if hinctnta in (1,2,3) then revenu=1;
if hinctnta in (4,5,6) then revenu=2;
if hinctnta in (7,8) then revenu=3;
if hinctnta in (9,10) then revenu=4;
if TXAUTEF in (0,1,2,3) then Efficacite=1;
if TXAUTEF in (4,5,6) then Efficacite=2;
if TXAUTEF in (7,8,9,10) then Efficacite=3;
if hinctnta in (1,2,3) then revenus=1;
if hinctnta in (9,10) then revenus=2;
attrib Revenu label="Revenu total net du ménage";
attrib SMDFSLV label="Pour une société juste, les différences de niveau de vie doivent être faibles";
attrib EARNPEN label="Les personnes à revenus plus élevés ou plus faibles doivent toucher une pension de retraite plus élevée";
attrib Efficacite label="Efficacité des autorités fiscales";
run;



Proc format;
value SMDFSLV
1 = "Fortement d'accord"
2 = "D'accord"
3 = "Neutre"
4 = "En désaccord"
5 = "Fortement en désaccord";
run;

Proc format;
value EARNPEN
1 = "Revenus élevés"
2 = "Pension égale"
3 = "Revenus faibles";
run;

Proc format;
value Efficacite
1 = "Inefficace"
2 = "Neutre"
3 = "Efficace";
run;

Proc format;
value Revenu /* Version à 4 modalités */
1 = "Faible"
2 = "Moyen-faible"
3 = "Moyen-élevé"
4 = "Elevé";
run;

Proc format;
value Revenus /* Version à 2 modalités */
1 = "Faible"
2 = "Elevé";
run;

Proc format;
value TXEARN
1 = "Payer la même pourcentage des revenus en taxes"
2 = "Les personnes à hauts revenus paient un pourcentage plus élevés en taxes"
3 = "Payer le même montant de taxes";
run;

Proc format;
value INSFBEN
1 = "Fortement d'accord"
2 = "D'accord"
3 = "Neutre"
4 = "En désaccord"
5 = "Fortement en désaccord";
run;



data ess;
set ess;
pspwght1=pspwght*1000;
run;




proc freq data=ess;
tables SMDFSLV*Revenu /NOROW NOPERCENT NOFREQ CELLCHI2 CHISQ;
WHERE (SMDFSLV ne 8) and (revenu ne .);
ODS OUTPUT crossTabFreqs=chi2;    /* Sauvegarde des résultats dans la table chi2 */
weight pspwght;
run;
/* Etape 2 : Représentation graphique */
proc sgplot data=chi2;
title "Répartition des opinions sur la redistribution des revenus selon le revenu du ménage";
heatmapparm y=Revenu x=SMDFSLV colorresponse=CellChiSquare;
text y=Revenu x=SMDFSLV text=CellChiSquare / textattrs=(size=11pt);
WHERE (SMDFSLV NE 8) and (revenu ne .);
format SMDFSLV SMDFSLV.
Revenu Revenu.;
run;



