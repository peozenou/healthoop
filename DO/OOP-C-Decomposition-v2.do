********************************************************************************
clear
tempfile tpf tpf1 tpf2
local path "C:/Users/wb380712/OneDrive - WBG/00_DATASPACE-WB/00_OOP-C-DECOMPOSITION/STATA"

*use "C:/Users/wb380712/WBG/Eko Setyo Pambudi - Database/LatestMasterFile/hfgsg-master-oct-2025.dta", clear 
use "C:/Users/wb380712/WBG/Eko Setyo Pambudi - Database/LatestMasterFile/hfgsg-master-dec-2025.dta", clear 

order wbcode year
save `tpf', replace

********************************************************************************

********************************************************************************
*** OOP SHARE OVER CONSUMPTION
********************************************************************************
gen  oopcons1 = (cooppc_usd*100/consumptnpc_usd23)
la var oopcons1 "Aggregate share of OOP over consumption (USD)"
gen  oopcons2 = (cooppc_lcu*100/consumptnpc_lcu23)
la var oopcons2 "Aggregate share of OOP over consumption (LCU)"
sum oopcons1 oopcons2, d
order wbcode year cooppc_lcu consumptnpc_lcu23 oopcons2 cooppc_usd consumptnpc_usd23 oopcons1
********************************************************************************

********************************************************************************
*** OUTLIER COUNTRIES (hfgsg-master-oct-2025.dta)
*--> Large difference between budget shares computed with LCU vs USD + OOP share >100% for TKM
*--> oopcons2 shows basing issues at the tail ==> use oopcons1 instead
/*
. sum oopcons1 oopcons2, d

        Aggregate share of OOP over consumption (USD)
-------------------------------------------------------------
      Percentiles      Smallest
 1%     .2467709        .007198
 5%     .7276506       .0207805
10%     1.132994       .0255124       Obs               3,587
25%     1.838302       .0501681       Sum of wgt.       3,587

50%     2.845344                      Mean           3.022837
                        Largest       Std. dev.      2.921443
75%     3.789812       34.01037
90%     4.766521        37.1088       Variance       8.534827
95%     5.376382        72.4679       Skewness       21.60237
99%     8.634086       116.8173       Kurtosis       743.4013

        Aggregate share of OOP over consumption (LCU)
-------------------------------------------------------------
      Percentiles      Smallest
 1%     .2489981        .007198
 5%     .7437708       .0207805
10%     1.134595       .0255124       Obs               3,632
25%      1.87855       .0501681       Sum of wgt.       3,632

50%     2.865695                      Mean           28.87691
                        Largest       Std. dev.      328.9541
75%     3.853974        4811.67
90%     4.814927       4822.182       Variance       108210.8
95%     5.698714       4840.633       Skewness       13.08192
99%     14.28716       5474.518       Kurtosis       176.8715

*** OUTLIER COUNTRIES (hfgsg-master-dec-2025.dta)
. sum oopcons1 oopcons2, d

        Aggregate share of OOP over consumption (USD)
-------------------------------------------------------------
      Percentiles      Smallest
 1%     .2419071       .0071997
 5%     .7316674       .0207854
10%     1.130279       .0255184       Obs               3,699
25%     1.850638       .0501801       Sum of wgt.       3,699

50%     2.879744                      Mean           3.066034
                        Largest       Std. dev.      2.906914
75%     3.891596         34.446
90%     4.813859       37.58412       Variance       8.450148
95%     5.501687       73.39615       Skewness        22.0273
99%     8.048205       118.3136       Kurtosis       773.4015

        Aggregate share of OOP over consumption (LCU)
-------------------------------------------------------------
      Percentiles      Smallest
 1%     .2419071       .0071997
 5%     .7386804       .0207854
10%     1.137324       .0255184       Obs               3,758
25%     1.866234       .0501801       Sum of wgt.       3,758

50%     2.878353                      Mean            30.3152
                        Largest       Std. dev.      347.1666
75%     3.886368       5130.048
90%     4.817831       5149.715       Variance       120524.6
95%     5.532898       5167.498       Skewness       13.10818
99%     12.58597       5824.804       Kurtosis       178.0974

. sum oopcons1 oopcons2 if wbcode=="TKM", d

        Aggregate share of OOP over consumption (USD)
-------------------------------------------------------------
      Percentiles      Smallest
 1%     8.250511       8.250511
 5%     8.250511       9.613526
10%     9.613526       10.92943       Obs                  13
25%     12.58597       12.58597       Sum of wgt.          13

50%     17.91252                      Mean           31.22002
                        Largest       Std. dev.      31.49016
75%       34.446         34.446
90%     73.39615       37.58412       Variance         991.63
95%     118.3136       73.39615       Skewness       1.912789
99%     118.3136       118.3136       Kurtosis       5.658906

        Aggregate share of OOP over consumption (LCU)
-------------------------------------------------------------
      Percentiles      Smallest
 1%     8.250511       8.250511
 5%     8.250511       9.613526
10%     9.613526       10.92943       Obs                  13
25%     12.58597       12.58597       Sum of wgt.          13

50%     17.91252                      Mean           31.22002
                        Largest       Std. dev.      31.49016
75%       34.446         34.446
90%     73.39615       37.58412       Variance         991.63
95%     118.3136       73.39615       Skewness       1.912789
99%     118.3136       118.3136       Kurtosis       5.658906

*/

*--> TURKMENISTAN REMAINS AN OUTLIER BOTH in USD AND LCU in 2010 | Remove for now, check later
drop if wbcode=="TKM"
********************************************************************************

********************************************************************************
*** CONSUMPTION SHARE OF INCOME
gen consgdp = consumptnpc_lcu23*100/cgdpc_lcu23
la var consgdp "Consumption share of GDP (%)"
********************************************************************************

********************************************************************************
*** SETUP BALANCED PANEL DATASET
egen i = group(wbcode)
labmask i, val(wbcode)
xtset i year
order i wbcode year oopcons* consgdp consumptnpc_usd23 cooppc_usd cgdpc_lcu23_imf consumptiongdp cooppc_lcu cpi cgdpc_lcu_ghed

sum year if cooppc_usd!=., d
/*
                            year
-------------------------------------------------------------
      Percentiles      Smallest
 1%         2000           2000
 5%         2001           2000
10%         2002           2000       Obs               4,489
25%         2006           2000       Sum of wgt.       4,489

50%         2012                      Mean           2011.667
                        Largest       Std. dev.      6.958669
75%         2018           2024
90%         2021           2024       Variance       48.42308
95%         2022           2024       Skewness      -.0170918
99%         2023           2024       Kurtosis        1.79786

*/

xtdes if cooppc_usd!=.
/*
       i:  2, 3, ..., 217                                    n =        190
    year:  2000, 2001, ..., 2024                             T =         25
           Delta(year) = 1 unit
           Span(year)  = 25 periods
           (i*year uniquely identifies each observation)

Distribution of T_i:   min      5%     25%       50%       75%     95%     max
                         6      24      24        24        24      25      25

     Freq.  Percent    Cum. |  Pattern
 ---------------------------+---------------------------
      159     83.68   83.68 |  111111111111111111111111.
       22     11.58   95.26 |  1111111111111111111111111
        2      1.05   96.32 |  ...111111111111111111111.
        1      0.53   96.84 |  ..................111111.
        1      0.53   97.37 |  .................1111111.
        1      0.53   97.89 |  ................11111111.
        1      0.53   98.42 |  .............11111111111.
        1      0.53   98.95 |  ...........1111111111111.
        1      0.53   99.47 |  ..........11111111111111.
        1      0.53  100.00 | (other patterns)
 ---------------------------+---------------------------
      190    100.00         |  XXXXXXXXXXXXXXXXXXXXXXXXX

*/

distinct wbcode if cooppc_usd!=. & year==2000
/*
-------------------------------
        |     total   distinct
--------+----------------------
 wbcode |       181        181
-------------------------------
*/

gen v = 1 if cooppc_usd!=.
bysort wbcode: egen SUMoop = sum(v)
tab SUMoop
/*
     SUMoop |      Freq.     Percent        Cum.
------------+-----------------------------------
          0 |      1,917       12.44       12.44
          6 |         71        0.46       12.90
          7 |         71        0.46       13.36
          8 |         71        0.46       13.82
         11 |         71        0.46       14.29
         13 |         71        0.46       14.75
         14 |         71        0.46       15.21
         21 |        142        0.92       16.13
         22 |         71        0.46       16.59
         24 |     11,289       73.27       89.86
         25 |      1,562       10.14      100.00
------------+-----------------------------------
      Total |     15,407      100.00
*/

distinct wbcode if SUMoop==23
/*
-------------------------------
        |     total   distinct
--------+----------------------
 wbcode |     11270        161
-------------------------------
*/
********************************************************************************

********************************************************************************
* Global population in 2023
gen pop23 = pop_total if year==2023
egen wPOP23 = sum(pop23) 
sum wPOP23
local p2 = r(mean)

keep if (year>=2000 & year<=2023 & SUMoop==24)
drop v SUMoop

xtdes

egen wPOP23_oop = sum(pop23)
sum wPOP23_oop
local p1 = r(mean)

*** Share of the world population for which we have balanced panel data on OOP between 2000 and 2023
di `p1'*100/`p2'
** 90.081828

*** Note to self. Several countries have missing consumptnpc_usd23. Think about a way to estimate.
save `tpf1', replace
********************************************************************************
use `tpf1', replace
*** Keep observations for which we have an aggregate budget share OOP/C
keep if oopcons1!=.

gen v = 1 if oopcons1!=.
bysort wbcode: egen SUMoop = sum(v)
tab SUMoop
/*
     SUMoop |      Freq.     Percent        Cum.
------------+-----------------------------------
          5 |         10        0.32        0.32
          6 |          6        0.19        0.52
          9 |          9        0.29        0.81
         10 |         10        0.32        1.14
         11 |         22        0.71        1.85
         14 |         14        0.45        2.30
         15 |         15        0.49        2.79
         16 |         16        0.52        3.31
         17 |         68        2.21        5.51
         18 |         18        0.58        6.10
         19 |         38        1.23        7.33
         20 |         60        1.95        9.28
         22 |         44        1.43       10.70
         23 |        161        5.22       15.93
         24 |      2,592       84.07      100.00
------------+-----------------------------------
      Total |      3,083      100.00
*/

keep if (year>=2000 & year<=2023 & SUMoop==24)
drop v SUMoop

egen wPOP23_oopsh = sum(pop23)
sum wPOP23_oopsh
local p3 = r(mean)
distinct wbcode

* Country categories
la def inc 1 "LIC" 2 "LMIC" 3 "UMIC" 4 "HIC"
gen INCgp = 1 if income=="Low income"
replace INCgp = 2 if income=="Lower middle income"
replace INCgp = 3 if income=="Upper middle income"
replace INCgp = 4 if (income=="High income: OECD" | income=="High income: nonOECD")
la val INCgp inc
la var INCgp "Income group category"

gen incgp2000 = 1 if income=="Low income" & year==2000
replace incgp2000 = 2 if income=="Lower middle income" & year==2000
replace incgp2000 = 3 if income=="Upper middle income" & year==2000
replace incgp2000 = 4 if (income=="High income: OECD" | income=="High income: nonOECD") & year==2000
bysort wbcode: egen INCgp2000 = mean(incgp2000)
la val INCgp2000 inc
la var INCgp2000 "Income group category in 2000"
drop incgp2000

gen incgp2023 = 1 if income=="Low income" & year==2023
replace incgp2023 = 2 if income=="Lower middle income" & year==2023
replace incgp2023 = 3 if income=="Upper middle income" & year==2023
replace incgp2023 = 4 if (income=="High income: OECD" | income=="High income: nonOECD") & year==2023
bysort wbcode: egen INCgp2023 = mean(incgp2023)
la val INCgp2023 inc
la var INCgp2023 "Income group category in 2023"
drop incgp2023

la def reg 1 "EAP" 2 "ECA" 3 "LAC" 4 "MNA" 5 "NAM" 6 "SAR" 7 "SSA"
gen REGgp = 1 if wbregion=="East Asia & Pacific"
replace REGgp = 2 if wbregion=="Europe & Central Asia"
replace REGgp = 3 if wbregion=="Latin America & Caribbean"
replace REGgp = 4 if wbregion=="Middle East & North Africa"
replace REGgp = 5 if wbregion=="North America"
replace REGgp = 6 if wbregion=="South Asia"
replace REGgp = 7 if wbregion=="Sub-Saharan Africa"
la val REGgp reg

*** Share of the world population for which we have balanced panel data on OOP budget shares between 2000 and 2023
di `p3'*100/`p2'
* 79.696103

* Income transition matrix
tab INCgp2000 INCgp2023 if year==2023
/*
    Income |
     group |
  category |        Income group category in 2023
   in 2000 |       LIC       LMIC       UMIC        HIC |     Total
-----------+--------------------------------------------+----------
       LIC |        15         22          6          0 |        43 
      LMIC |         0          7         19          4 |        30 
      UMIC |         0          1         10          7 |        18 
       HIC |         0          0          0         16 |        16 
-----------+--------------------------------------------+----------
     Total |        15         30         35         27 |       107 
*/
********************************************************************************

********************************************************************************
* Ln
gen lnY = ln( cgdpc_usd23_imf )
la var lnY "(Ln) GDP per capita, (cons. 2023 USD)"
gen lnC = ln( consumptnpc_usd23 )
la var lnC "(Ln) Consumption per capita, (cons. 2023 USD)"
gen lnH = ln( cooppc_usd )
la var lnH "(Ln) Health OOP per capita, (cons. 2023 USD)"

* GGE per capita in constant terms
gen cggepc_lcu = ggegdp_ghed/100*cgdpc_lcu23
gen cggepc_usd = ggegdp_ghed/100*cgdpc_usd23

order i wbcode year INCgp INCgp2000 INCgp2023 REGgp pop_total oopcons* oopche chegdp cooppc_usd consumptnpc_usd23 cgdpc_usd23_imf consumptiongdp wbname wbregion income lendingcat fragile GFF lnY lnC lnH

save `tpf', replace
save "`path'/DATA/OOP-C-panel", replace
********************************************************************************



********************************************************************************
*** GDP | OOP | C | OOP/C AGGREGATE TENDS
use `tpf', clear
collapse (mean) oopcons* consgdp oopche chegdp cooppc_usd consumptnpc_usd23 cgdpc_usd23_imf [aw=pop_total], by(year)
gen line=1
gen label = "Global"
order line
save `tpf1', replace

use `tpf', clear
collapse (mean) oopcons* consgdp oopche chegdp cooppc_usd consumptnpc_usd23 cgdpc_usd23_imf [aw=pop_total], by(REGgp year)
decode REGgp, gen(label)
gen line = REGgp+1
drop REGgp
append using `tpf1'
order line
save `tpf1', replace

use `tpf', clear
collapse (mean) oopcons* consgdp oopche chegdp cooppc_usd consumptnpc_usd23 cgdpc_usd23_imf [aw=pop_total], by(INCgp2023 year)
decode INCgp2023, gen(label)
gen line = INCgp+8
drop INCgp2023
append using `tpf1'
order line
labmask line, value(label)
sort line year
drop label
save `tpf1', replace

/*
********************************************************************************
* Aggregate income trends
#delimit ;
twoway 
(line cgdpc_usd23_imf year if line==1, sort lcolor(navy) lwidth(vthick) lpattern(dash)) 
(line cgdpc_usd23_imf year if line==2, sort lcolor(midblue) lwidth(medthick) lpattern(solid)) 
(line cgdpc_usd23_imf year if line==3, sort lcolor(cranberry) lwidth(medthick) lpattern(solid)) 
(line cgdpc_usd23_imf year if line==4, sort lcolor(styellow) lwidth(medthick)) 
(line cgdpc_usd23_imf year if line==5, sort lcolor(dkorange) lwidth(medthick)) 
(line cgdpc_usd23_imf year if line==7, sort lcolor(midgreen) lwidth(medthick) lpattern(solid)) 
(line cgdpc_usd23_imf year if line==8, sort lcolor(purple) lwidth(medthick)) 
(line cgdpc_usd23_imf year if line==9, sort lcolor(gray%35) lwidth(thick) lpattern(dash)) 
(line cgdpc_usd23_imf year if line==10, sort lcolor(gray%65) lwidth(thick) lpattern(dash)) 
(line cgdpc_usd23_imf year if line==11, sort lcolor(gray) lwidth(thick) lpattern(dash))
, 
ytitle("Real GDP per capita (2023 USD)") 
ytitle(, size(small) margin(medium)) 
ylabel(1000 "1k" 5000 "5k" 10000 "10k" 15000 "15k" 20000 "20k" 25000 "25k", labsize(small) angle(horizontal) grid gmin gmax) 
xtitle("") xtitle(, size(small) margin(medium)) xlabel(2000(1)2023, labsize(small) angle(forty_five) grid gmin gmax) 
title("Aggregate income (GDP per capita)", size(medlarge)) 
subtitle("(by WB regions and income groups, 2000-2023)", size(medsmall)) 
note("Source: World Bank (2025) WDI and IMF (2025) WEO." 
"Note: Population weighted aggregates for a sample of 107 countries with balanced panel data on aggregate consumption and health expenditure." "Altogether, these countries represent close to 80% of the world population in 2023." 
"Income group categories are defined as of 2023.", size(vsmall) span) 
legend(order(1 "Global" 2 "EAP" 3 "ECA" 4 "LAC" 5 "MNA" 6 "SAR" 7 "SSA" 8 "LICs" 9 "LMICs" 10 "UMICs") rows(2) size(vsmall) position(6))
;
#delimit cr
graph export "`path'/FIGURES/Aggregate-Income-Trend.png", replace as(png) width(3000)
********************************************************************************

********************************************************************************
* Aggregate consumption trends
#delimit ;
twoway 
(line consumptnpc_usd23 year if line==1, sort lcolor(navy) lwidth(vthick) lpattern(dash)) 
(line consumptnpc_usd23 year if line==2, sort lcolor(midblue) lwidth(medthick) lpattern(solid)) 
(line consumptnpc_usd23 year if line==3, sort lcolor(cranberry) lwidth(medthick) lpattern(solid)) 
(line consumptnpc_usd23 year if line==4, sort lcolor(styellow) lwidth(medthick)) 
(line consumptnpc_usd23 year if line==5, sort lcolor(dkorange) lwidth(medthick)) 
(line consumptnpc_usd23 year if line==7, sort lcolor(midgreen) lwidth(medthick) lpattern(solid)) 
(line consumptnpc_usd23 year if line==8, sort lcolor(purple) lwidth(medthick)) 
(line consumptnpc_usd23 year if line==9, sort lcolor(gray%35) lwidth(thick) lpattern(dash)) 
(line consumptnpc_usd23 year if line==10, sort lcolor(gray%65) lwidth(thick) lpattern(dash)) 
(line consumptnpc_usd23 year if line==11, sort lcolor(gray) lwidth(thick) lpattern(dash))
, 
ytitle("Real consumption per capita (2023 USD)") 
ytitle(, size(small) margin(medium)) 
ylabel(2000 "2k" 4000 "4k" 6000 "6k" 8000 "8k" 10000 "10k" 12000 "12k", labsize(small) angle(horizontal) grid gmin gmax) 
xtitle("") xtitle(, size(small) margin(medium)) xlabel(2000(1)2023, labsize(small) angle(forty_five) grid gmin gmax) 
title("Aggregate consumption per capita", size(medlarge)) 
subtitle("(by WB regions and income groups, 2000-2023)", size(medsmall)) 
note("Source: World Bank (2025) WDI and IMF (2025) WEO." 
"Note: Population weighted aggregates for a sample of 107 countries with balanced panel data on aggregate consumption and health expenditure." "Altogether, these countries represent close to 80% of the world population in 2023." 
"Income group categories are defined as of 2023.", size(vsmall) span) 
legend(order(1 "Global" 2 "EAP" 3 "ECA" 4 "LAC" 5 "MNA" 6 "SAR" 7 "SSA" 8 "LICs" 9 "LMICs" 10 "UMICs") rows(2) size(vsmall) position(6))
;
#delimit cr
graph export "`path'/FIGURES/Aggregate-Consumption-Trend.png", replace as(png) width(3000)
********************************************************************************

********************************************************************************
* Aggregate health spending trends
#delimit ;
twoway 
(line cooppc_usd year if line==1, sort lcolor(navy) lwidth(vthick) lpattern(dash)) 
(line cooppc_usd year if line==2, sort lcolor(midblue) lwidth(medthick) lpattern(solid)) 
(line cooppc_usd year if line==3, sort lcolor(cranberry) lwidth(medthick) lpattern(solid)) 
(line cooppc_usd year if line==4, sort lcolor(styellow) lwidth(medthick)) 
(line cooppc_usd year if line==5, sort lcolor(dkorange) lwidth(medthick)) 
(line cooppc_usd year if line==7, sort lcolor(midgreen) lwidth(medthick) lpattern(solid)) 
(line cooppc_usd year if line==8, sort lcolor(purple) lwidth(medthick)) 
(line cooppc_usd year if line==9, sort lcolor(gray%35) lwidth(thick) lpattern(dash)) 
(line cooppc_usd year if line==10, sort lcolor(gray%65) lwidth(thick) lpattern(dash)) 
(line cooppc_usd year if line==11, sort lcolor(gray) lwidth(thick) lpattern(dash))
, 
ytitle("Real health OOP per capita (2023 USD)") 
ytitle(, size(small) margin(medium)) 
ylabel(0(50)400, labsize(small) angle(horizontal) grid gmin gmax) 
xtitle("") xtitle(, size(small) margin(medium)) xlabel(2000(1)2023, labsize(small) angle(forty_five) grid gmin gmax) 
title("Aggregate health OOP spending per capita", size(medlarge)) 
subtitle("(by WB regions and income groups, 2000-2023)", size(medsmall)) 
note("Source: World Bank (2025) WDI and IMF (2025) WEO." 
"Note: Population weighted aggregates for a sample of 107 countries with balanced panel data on aggregate consumption and health expenditure." "Altogether, these countries represent close to 80% of the world population in 2023." 
"Income group categories are defined as of 2023.", size(vsmall) span) 
legend(order(1 "Global" 2 "EAP" 3 "ECA" 4 "LAC" 5 "MNA" 6 "SAR" 7 "SSA" 8 "LICs" 9 "LMICs" 10 "UMICs") rows(2) size(vsmall) position(6))
;
#delimit cr
graph export "`path'/FIGURES/Aggregate-OOP-Trend.png", replace as(png) width(3000)
********************************************************************************

********************************************************************************
use `tpf', clear

xtreg lnC lnY, fe
xtreg lnH lnC, fe
xtreg lnH lnY, fe

********************************************************************************
#delimit ;
twoway 
(scatter lnC lnY if INCgp==1, sort mcolor(maroon%35) msize(medium) msymbol(circle) colordiscrete colorrule(linear) colorstart(orange)) 
(scatter lnC lnY if INCgp==2, sort mcolor(orange%35) msize(medium) msymbol(circle)) 
(scatter lnC lnY if INCgp==3, sort mcolor(midblue%35) msize(medium) msymbol(circle)) 
(scatter lnC lnY if INCgp==4, sort mcolor(midgreen%35) msize(medsmall) msymbol(circle)) 
(lfitci lnC lnY, lcolor(navy) clwidth(thick) clpattern(dash))
(pcarrowi 10 8 9 9, lcolor(navy) mlcolor(navy) mlabc(navy) mlabp(9) mlabsize(vsmall)) 
, 
ytitle("(Ln) Real consumption per capita" "(2023, USD)") 
ytitle(, size(small) margin(medium)) 
ylabel(4 "55" 5 "150" 6 "400" 7 "1,100" 8 "3k" 9 "8k" 10 "22k" 11 "60k" 12 "162k", labsize(small) angle(horizontal) grid gmin gmax) 
xtitle("(Ln) Real GDP per capita (2023, USD)") 
xtitle(, size(small) margin(small)) 
xlabel(6 "400" 7 "1,100" 8 "3k" 9 "8k" 10 "22k" 11 "60k" 12 "162k", labsize(small) grid gmin gmax) 
title("Aggregate income and consumption", size(medlarge)) 
subtitle("(2000-2023)", size(medsmall)) 
note("Source: World Bank (2025) WDI and IMF (2025) WEO." 
"Note: Population weighted aggregates for a sample of 107 countries with balanced panel data on aggregate consumption and health expenditure." "Altogether, these countries represent close to 80% of the world population in 2023." 
"Income group categories are year-specific.", size(tiny) span) 
legend(order(1 "LICs" 2 "LMICs" 3 "UMICs" 4 "HICs") rows(1) size(small) position(6))
text(10.8 7.2 "Ln(C{sub:it}) = {&alpha} + {bf:{&beta}}*Ln(GDP{sub:it}) + {&mu}{sub:i} +{&epsilon}{sub:it}", color(navy) size(vsmall)) 
text(10.3 7.13 "{&beta} (elasticity) = {bf:0.89} (p = 0.00)", color(navy) size(vsmall)) 
text(9.8 7.1 "R{sup:2} = 0.96 (W=0.78 | B=0.96)", color(navy) size(vsmall)) 
;
#delimit cr
graph export "`path'/FIGURES/Aggregate-C-Y.png", replace as(png) width(3000)
********************************************************************************

********************************************************************************
#delimit ;
twoway 
(scatter lnH lnC if INCgp==1, sort mcolor(maroon%35) msize(medium) msymbol(circle) colordiscrete colorrule(linear) colorstart(orange)) 
(scatter lnH lnC if INCgp==2, sort mcolor(orange%35) msize(medium) msymbol(circle)) 
(scatter lnH lnC if INCgp==3, sort mcolor(midblue%35) msize(medium) msymbol(circle)) 
(scatter lnH lnC if INCgp==4, sort mcolor(midgreen%35) msize(medsmall) msymbol(circle)) 
(lfitci lnH lnC, lcolor(navy) clwidth(thick) clpattern(dash))
(pcarrowi 6 7 4.3 7.7, lcolor(navy) mlcolor(navy) mlabc(navy) mlabp(9) mlabsize(vsmall)) 
, 
ytitle("(Ln) Real health spending per capita" "(2023, USD)") 
ytitle(, size(small) margin(medium)) 
ylabel(1 "3" 2 "7.4" 3 "20"  4 "55" 5 "150" 6 "400" 7 "1,100" 8 "3k", labsize(small) angle(horizontal) grid gmin gmax) 
xtitle("(Ln) Real consumption per capita (2023, USD)") 
xtitle(, size(small) margin(small)) 
xlabel(5 "150" 6 "400" 7 "1,100" 8 "3k" 9 "8k" 10 "22k" 11 "60k", labsize(small) grid gmin gmax) 
title("Aggregate health spending and consumption", size(medlarge)) 
subtitle("(2000-2023)", size(medsmall)) 
note("Source: World Bank (2025) WDI and IMF (2025) WEO." 
"Note: Population weighted aggregates for a sample of 107 countries with balanced panel data on aggregate consumption and health expenditure." "Altogether, these countries represent close to 80% of the world population in 2023." 
"Income group categories are year-specific.", size(tiny) span) 
legend(order(1 "LICs" 2 "LMICs" 3 "UMICs" 4 "HICs") rows(1) size(small) position(6))

text(6.8 6.4 "Ln(H{sub:it}) = {&alpha} + {bf:{&beta}}*Ln(C{sub:it}) + {&mu}{sub:i} +{&epsilon}{sub:it}", color(navy) size(vsmall)) 
text(6.3 6.41 "{&beta} (elasticity) = {bf:0.95} (p = 0.00)", color(navy) size(vsmall)) 
text(5.8 6.39 "R{sup:2} = 0.83 (W=0.42 | B=0.85)", color(navy) size(vsmall))

;
#delimit cr
graph export "`path'/FIGURES/Aggregate-H-C.png", replace as(png) width(3000)
********************************************************************************
*/
********************************************************************************

********************************************************************************
*** Yearly changes
use `tpf', clear
keep i wbcode wbname year oopcons* oopche chegdp consgdp cooppc_usd cooppc_lcu consumptnpc_usd23 consumptnpc_lcu23 cgdpc_usd23 cgdpc_lcu23 cdomphepc_lcu cdomphepc_usd domphegge ggegdp_ghed cggepc_*
order i wbname wbcode year oopcons* oopche chegdp consgdp cgdpc_usd23 consumptnpc_usd23 cooppc_usd cgdpc_lcu23 consumptnpc_lcu23 cooppc_lcu cdomphepc_lcu cdomphepc_usd domphegge ggegdp_ghed cggepc_*

* 1) Panel setup
xtset i year
gen Y = cooppc_usd

gen a = oopcons1/100
gen b = consgdp/100
gen c = cgdpc_usd23

gen aa = oopche/100
gen bb = chegdp/100
gen cc = cgdpc_usd23

* 2) (Just in case) Fix zeros/negatives safely (LMDI needs positives)
local eps = 1e-12
foreach v in a b c aa bb cc {
    replace `v' = `eps' if `v' <= 0 | missing(`v')
}
* check
gen double OOPcap_1 = a*b*c
gen double OOPcap_2 = aa*bb*cc

sum OOPcap* cooppc_usd

/*
    Variable |        Obs        Mean    Std. dev.       Min        Max
-------------+---------------------------------------------------------
    OOPcap_1 |      2,592    205.8772    339.3333   1.575139   2595.633
    OOPcap_2 |      2,592    206.0849    338.2369   1.575137   2591.482
  cooppc_usd |      2,592    205.8772    339.3333   1.575139   2595.633
*/

* 3) Compute log changes of each factor (between t and t-1)
gen double dln_a = ln(a) - ln(L.a)
gen double dln_b = ln(b) - ln(L.b)
gen double dln_c = ln(c) - ln(L.c)
gen double dln_aa = ln(aa) - ln(L.aa)
gen double dln_bb = ln(bb) - ln(L.bb)
gen double dln_cc = ln(cc) - ln(L.cc)

* 4) Log-mean weight for Y between t and t-1:
*     L(Y1,Y0) = (Y - L.Y) / (ln(Y) - ln(L.Y)), with limit = Y if Y == L.Y
gen double denomY = ln(Y) - ln(L.Y)
gen double wY     = cond(Y!=L.Y & denomY!=., (Y - L.Y) / denomY, Y)

* 5) LMDI additive contributions (exact, in levels of Y)
gen double dY_a = wY * dln_a
gen double dY_b = wY * dln_b
gen double dY_c = wY * dln_c
gen double dY_aa = wY * dln_aa
gen double dY_bb = wY * dln_bb
gen double dY_cc = wY * dln_cc

* 6) Diagnostics: contributions sum to level change ΔY (no residual)
gen double dY    = Y - L.Y
gen double dY_sum_1 = dY_a + dY_b + dY_c
gen double dY_sum_2 = dY_aa + dY_bb + dY_cc
gen double resid_1 = dY - dY_sum_1
gen double resid_2 = dY - dY_sum_2

/*
                           resid_1
-------------------------------------------------------------
      Percentiles      Smallest
 1%    -.0001077      -.0002842
 5%    -.0000398      -.0002762
10%    -.0000185       -.000271       Obs               2,552
25%    -4.52e-06      -.0002301       Sum of wgt.       2,552

50%     9.73e-08                      Mean           3.67e-07
                        Largest       Std. dev.      .0000341
75%     4.79e-06        .000256
90%     .0000191       .0003291       Variance       1.16e-09
95%     .0000389       .0003318       Skewness       .8236442
99%     .0001091       .0003825       Kurtosis       30.87813

                           resid_2
-------------------------------------------------------------
      Percentiles      Smallest
 1%     -6.69186      -69.01736
 5%    -2.086311      -31.71758
10%    -.8813042      -31.44162       Obs               2,552
25%    -.0610319      -24.51126       Sum of wgt.       2,552

50%    -.0000108                      Mean           -.034811
                        Largest       Std. dev.      3.086207
75%     .0233543       32.15752
90%     .6053876       32.25651       Variance       9.524676
95%     1.558082       32.96216       Skewness      -1.735965
99%     7.152669       51.59613       Kurtosis       165.9319

*/

* Express factor shares of the change
gen double share_a = dY_a / dY   if dY!=0
gen double share_b = dY_b / dY   if dY!=0
gen double share_c = dY_c / dY   if dY!=0
gen double share_aa = dY_aa / dY   if dY!=0
gen double share_bb = dY_bb / dY   if dY!=0
gen double share_cc = dY_cc / dY   if dY!=0

sum share_a share_b share_c
sum share_aa share_bb share_cc

********************************************************************************
*** Agregate analysis within specific time period

local miny = 2010
local maxy = 2023
* Keep a clean mask for the window
local in in1023
gen byte  `in' = inrange(year, `miny',`maxy')

* Period totals by country
bys i: egen double dY_a_`miny'_`maxy' = total(dY_a * `in')
bys i: egen double dY_b_`miny'_`maxy' = total(dY_b * `in')
bys i: egen double dY_c_`miny'_`maxy' = total(dY_c * `in')
bys i: egen double dY_`miny'_`maxy' = total(dY * `in')
bys i: egen double dY_aa_`miny'_`maxy' = total(dY_aa * `in')
bys i: egen double dY_bb_`miny'_`maxy' = total(dY_bb * `in')
bys i: egen double dY_cc_`miny'_`maxy' = total(dY_cc * `in')

gen double resid1_`miny'_`maxy' = dY_`miny'_`maxy' - (dY_a_`miny'_`maxy' + dY_b_`miny'_`maxy' + dY_c_`miny'_`maxy')
gen double resid2_`miny'_`maxy' = dY_`miny'_`maxy' - (dY_aa_`miny'_`maxy' + dY_bb_`miny'_`maxy' + dY_cc_`miny'_`maxy')

* Pooled shares (exact decomposition over the multi-year window)
gen double sh_a_pool = dY_a_`miny'_`maxy' / dY_`miny'_`maxy' if dY_`miny'_`maxy'!=0
gen double sh_b_pool = dY_b_`miny'_`maxy' / dY_`miny'_`maxy' if dY_`miny'_`maxy'!=0
gen double sh_c_pool = dY_c_`miny'_`maxy' / dY_`miny'_`maxy' if dY_`miny'_`maxy'!=0
gen double sh_aa_pool = dY_aa_`miny'_`maxy' / dY_`miny'_`maxy' if dY_`miny'_`maxy'!=0
gen double sh_bb_pool = dY_bb_`miny'_`maxy' / dY_`miny'_`maxy' if dY_`miny'_`maxy'!=0
gen double sh_cc_pool = dY_cc_`miny'_`maxy' / dY_`miny'_`maxy' if dY_`miny'_`maxy'!=0


sum sh_a_pool sh_b_pool sh_c_pool
sum sh_aa_pool sh_bb_pool sh_cc_pool

********************************************************************************

**** STOPPED HERE ******


********************************************************************************
#delimit ;
twoway 
(pcarrowi 250000 2010 215000 2011, lcolor(midblue) mlcolor(midblue) mlabc(midblue) mlabp(9) mlabsize(vsmall))
(pcarrowi 200000 2005 160000 2007, lcolor(maroon) mlcolor(maroon) mlabc(maroon) mlabp(9) mlabsize(vsmall)) 
(pcarrowi 100000 2013 145000 2012, lcolor(orange) mlcolor(orange) mlabc(orange) mlabp(9) mlabsize(vsmall)) 

(connected cooppc_lcu year, sort mcolor(midblue) msize(small) msymbol(square) lcolor(midblue) lwidth(medthick) lpattern(solid)) 
(connected consumptnpc_lcu22 year, sort yaxis(2) mcolor(orange) msize(small) msymbol(circle) lcolor(orange) lwidth(medthick) lpattern(solid)) 
(connected cgdpc_lcu22 year, sort yaxis(2) mcolor(maroon) msize(small) msymbol(triangle) lcolor(maroon) lwidth(medthick) lpattern(solid)) 
if wbcode=="KHM"
, 
ytitle("Health OOP Per Capita" "(1,000 LCU)") 
ytitle(, size(small) margin(medium)) 
ylabel(0 "0" 50000 "50" 100000 "100" 150000 "150" 200000 "200" 250000 "250" 300000 "300", labsize(vsmall) angle(horizontal) grid gmin gmax) 
ytitle("Aggregate Consumption and Income" "(1,000 LCU)", axis(2)) 
ytitle(, size(small) margin(medium) axis(2)) 
ylabel(0 "0" 1000000 "1k" 2000000 "2k" 3000000 "3k" 4000000 "4k" 5000000 "5k" 6000000 "6k" 7000000 "7k" 8000000 "8k" 9000000 "9k" 10000000 "10k", labsize(vsmall) nogrid axis(2)) 
xtitle("") 
xlabel(2000(1)2022, labels labsize(vsmall) angle(forty_five) grid gmin gmax) 
title("Aggregate Income and Spending Trends", size(medlarge)) 
subtitle("Cambodia, 2000-2022", size(medsmall)) 
note("Source: WHO GHED (2025) and WB WDI (2025)." 
"Note: Monetary values are in constant 2022 LCU.", size(tiny) span) 
legend(order(4 "Health OOP/cap (left axis)" 5 "Consumption/cap (right axis)" 6 "GDP/cap (right axis)") rows(1) size(vsmall) position(6) span)
text(255000 2009.5 "Health OOP increased by about {bf:3.7%} annually" "between 2000 and 2022", color(midblue) size(vsmall) justification(left))

text(205000 2005 "GDP per capita increased by about {bf:5.7%} annually" "between 2000 and 2022", color(maroon) size(vsmall) justification(left))

text(90000 2014 "Consumption per capita increased by about {bf:3.8%} annually" "between 2000 and 2022", color(orange) size(vsmall) justification(left))

;
#delimit cr
graph export "`path'/FIGURES/Cambodia-1.png", replace as(png) width(3000)
********************************************************************************

********************************************************************************
#delimit ;
twoway 
(connected oopcons2 year if wbcode=="KHM", sort mcolor(midblue) msize(small) msymbol(square) lcolor(midblue) lwidth(medthick) lpattern(solid)) 
(connected consgdp year, sort yaxis(2) mcolor(orange) msize(small) msymbol(circle) lcolor(orange) lwidth(medthick) lpattern(solid)) 
if wbcode=="KHM"
, 
ytitle("Health OOP share of Consumption (%)") 
ytitle(, size(small) margin(medium)) 
yscale(lcolor(midblue)) 
ylabel(1(0.5)5, labsize(vsmall) labcolor(midblue) tlcolor(midblue) grid gmin gmax) 
ytitle("Consumption share of GDP (%)", axis(2)) 
ytitle(, size(small) margin(medium) axis(2)) 
yscale(lcolor(orange) axis(2)) 
ylabel(50(5)90, labsize(vsmall) labcolor(orange) tlcolor(orange) axis(2)) 
xtitle("") 
xlabel(2000(1)2022, labsize(vsmall) angle(forty_five) grid gmin gmax) 
title("Budget Shares", size(medlarge)) 
subtitle("Cambodia, 2000-2022", size(medsmall)) 
note("Source: WHO GHED (2025) and WB WDI (2025).", size(tiny) span) 
legend(order(1 "OOP share of consumption (%, left axis)" 2 "Consumption share of income (%, right axis)") rows(1) size(vsmall) position(6))
;
#delimit cr
graph export "`path'/FIGURES/Cambodia-2.png", replace as(png) width(3000)
********************************************************************************

********************************************************************************
#delimit ;
twoway 
(connected cdomphepc_lcu year, sort mcolor(midgreen) msize(small) msymbol(square) lcolor(midgreen) lwidth(medthick) lpattern(solid)) 
(connected  cggepc_lcu year, sort yaxis(2) mcolor(blue) msize(small) msymbol(circle) lcolor(blue) lwidth(medthick) lpattern(solid)) 
(connected cgdpc_lcu22 year, sort yaxis(2) mcolor(maroon) msize(small) msymbol(triangle) lcolor(maroon) lwidth(medthick) lpattern(solid)) 
if wbcode=="KHM"
, 
ytitle("Domestic public health exp. Per Capita" "(1,000 LCU)") 
ytitle(, size(small) margin(medium)) 
ylabel(0 "0" 50000 "50" 100000 "100" 150000 "150" 200000 "200" 250000 "250" 300000 "300", labsize(vsmall) angle(horizontal) grid gmin gmax) 
ytitle("Public Budget (GGE) and Income" "(1,000 LCU)", axis(2)) 
ytitle(, size(small) margin(medium) axis(2)) 
ylabel(0 "0" 1000000 "1k" 2000000 "2k" 3000000 "3k" 4000000 "4k" 5000000 "5k" 6000000 "6k" 7000000 "7k" 8000000 "8k" 9000000 "9k" 10000000 "10k", labsize(vsmall) nogrid axis(2)) 
xtitle("") 
xlabel(2000(1)2022, labels labsize(vsmall) angle(forty_five) grid gmin gmax) 
title("Aggregate Income and Spending Trends", size(medlarge)) 
subtitle("Cambodia, 2000-2022", size(medsmall)) 
note("Source: WHO GHED (2025) and WB WDI (2025)." 
"Note: Monetary values are in constant 2022 LCU.", size(tiny) span) 
legend(order(1 "Dom. PHE/cap (left axis)" 2 "GGE/cap (right axis)" 3 "GDP/cap (right axis)") rows(1) size(vsmall) position(6) span)
text(75000 2009.5 "Domestic PHE increased by about {bf:5.3%} annually" "between 2000 and 2022", color(midgreen) size(vsmall) justification(left))

text(165000 2005 "GDP per capita increased by about {bf:5.7%} annually" "between 2000 and 2022", color(maroon) size(vsmall) justification(left))

text(10000 2016 "GGE per capita increased by about {bf:6.2%} annually" "between 2000 and 2022", color(blue) size(vsmall) justification(left))
;
#delimit cr
graph export "`path'/FIGURES/Cambodia-3.png", replace as(png) width(3000)
********************************************************************************

********************************************************************************
#delimit ;
twoway 
(connected domphegge year if wbcode=="KHM", sort mcolor(midgreen) msize(small) msymbol(square) lcolor(midgreen) lwidth(medthick) lpattern(solid)) 
(connected ggegdp_ghed year, sort yaxis(2) mcolor(blue) msize(small) msymbol(circle) lcolor(blue) lwidth(medthick) lpattern(solid)) 
if wbcode=="KHM"
, 
ytitle("PHE share of GGE (%)") 
ytitle(, size(small) margin(medium)) 
yscale(lcolor(midgreen)) 
ylabel(5(1)10, labsize(vsmall) labcolor(midgreen) tlcolor(midgreen) grid gmin gmax) 
ytitle("GGE share of GDP (%)", axis(2)) 
ytitle(, size(small) margin(medium) axis(2)) 
yscale(lcolor(blue) axis(2)) 
ylabel(10(1)21, labsize(vsmall) labcolor(blue) tlcolor(blue) axis(2)) 
xtitle("") 
xlabel(2000(1)2022, labsize(vsmall) angle(forty_five) grid gmin gmax) 
title("Budget Shares", size(medlarge)) 
subtitle("Cambodia, 2000-2022", size(medsmall)) 
note("Source: WHO GHED (2025) and WB WDI (2025).", size(tiny) span) 
legend(order(1 "PHE share of GGE (%, left axis)" 2 "GGE share of GDP (%, right axis)") rows(1) size(vsmall) position(6))
;
#delimit cr
graph export "`path'/FIGURES/Cambodia-4.png", replace as(png) width(3000)
********************************************************************************

********************************************************************************
*** Long run average annual changes | Country Level
use `tpf', clear
keep if year==2000 | year==2022

* GGE per capita in constant terms
*gen cggepc_lcu = ggegdp_ghed/100*cgdpc_lcu22
*gen cggepc_usd = ggegdp_ghed/100*cgdpc_usd22

keep wbcode wbname year oopcons* consgdp cooppc_usd cooppc_lcu consumptnpc_usd22 consumptnpc_lcu22 cgdpc_usd22 cgdpc_lcu22 cdomphepc_lcu cdomphepc_usd domphegge ggegdp_ghed cggepc_lcu cggepc_usd

rename ggegdp_ghed ggegdp

rename cooppc_lcu OOPpc_lcu
rename consumptnpc_lcu22 CONSpc_lcu
rename cgdpc_lcu22 GDPpc_lcu
rename cdomphepc_lcu PHEpc_lcu

rename cooppc_usd OOPpc_usd
rename consumptnpc_usd22 CONSpc_usd
rename cgdpc_usd22 GDPpc_usd
rename cdomphepc_usd PHEpc_usd

foreach v of var oopcons* consgdp OOPpc_lcu CONSpc_lcu GDPpc_lcu OOPpc_usd CONSpc_usd GDPpc_usd PHEpc_lcu PHEpc_usd domphegge ggegdp cggepc_lcu cggepc_usd {
	rename `v' `v'_
}

* Reshape dataset wide format
reshape wide oopcons*_ consgdp_ OOPpc_lcu_ CONSpc_lcu_ GDPpc_lcu_ OOPpc_usd_ CONSpc_usd_ GDPpc_usd_ PHEpc_lcu PHEpc_usd domphegge_ ggegdp_ cggepc_*, i(wbcode wbname) j(year)
sort wbcode
save `tpf1', replace

use `tpf', clear
keep if year==2022
keep wbcode income wbregion
sort wbcode 
merge 1:1 wbcode using `tpf1'
tab _m
keep if _m==3
drop _m

gen d_PHE  = ((((PHEpc_lcu_2022/PHEpc_lcu_2000)^(1/(2022-2000)))-1)*100)
la var d_PHE "Average annual % change in domestic PHE per capita (2000-2022)"
gen d_OOP  = ((((OOPpc_lcu_2022/OOPpc_lcu_2000)^(1/(2022-2000)))-1)*100)
la var d_OOP "Average annual % change in OOP per capita (2000-2022)"
gen d_GGE  = ((((cggepc_lcu_2022/cggepc_lcu_2000)^(1/(2022-2000)))-1)*100)
la var d_GGE "Average annual % change in GGE per capita (2000-2022)"
gen d_CONS  = ((((CONSpc_lcu_2022/CONSpc_lcu_2000)^(1/(2022-2000)))-1)*100)
la var d_OOP "Average annual % change in Consumption per capita (2000-2022)"
gen doopsh = ((((oopcons2_2022/oopcons2_2000)^(1/(2022-2000)))-1)*100)
la var doopsh "Average annual % change in OOP consumption share (2000-2022)"
gen dphegge = ((((domphegge_2022/domphegge_2000)^(1/(2022-2000)))-1)*100)
la var dphegge "Average annual % change in PHE share of GGE (2000-2022)"
gen dconsh = ((((consgdp_2022/consgdp_2000)^(1/(2022-2000)))-1)*100)
la var dconsh "Average annual % change in consumption share (2000-2022)"
gen dggegdp = ((((ggegdp_2022/ggegdp_2000)^(1/(2022-2000)))-1)*100)
la var dggegdp "Average annual % change in GGE share of GDP (2000-2022)"
gen dgdpc = ((((GDPpc_lcu_2022/GDPpc_lcu_2000)^(1/(2022-2000)))-1)*100)
la var dgdpc "Average annual % change in GDP per capita (2000-2022)"
gen dsumoop = doopsh+dconsh+dgdpc
la var dsumoop "Sum of component changes in D.OOP/cap"
gen dsumphe = dphegge+dggegdp+dgdpc
la var dsumphe "Sum of component changes in D.OOP/cap"

gen sh1_oopsh = (doopsh*100/dsumoop)
la var sh1_oopsh "% OOP share of C"
gen sh1_consh = (dconsh*100/dsumoop)
la var sh1_consh "% C share of Y"
gen sh1_gdpsh = (dgdpc*100/dsumoop)
la var sh1_gdpsh "% GDP/cap"

gen sh2_phegge = (dphegge*100/dsumphe)
la var sh2_phegge "% PHE share of GGE"
gen sh2_ggegdp = (dggegdp*100/dsumphe)
la var sh2_ggegdp "% GGE share of GDP"
gen sh2_gdpsh = (dgdpc*100/dsumphe)
la var sh2_gdpsh "% GDP/cap"

gen inc = 1 if income=="Low income"
replace inc = 2 if income=="Lower middle income"
replace inc = 3 if income=="Upper middle income"
replace inc = 4 if income=="High income: nonOECD" | income=="High income: OECD"
la def inc 1 "LICs" 2 "LMICs" 3 "UMICs" 4 "HICs", modify
la val inc inc
order wbregion wbname wbcode income inc d_GGE d_OOP dsum* sh*_* doopsh dconsh dgdpc d_PHE dphegge dggegdp

keep wbregion wbname wbcode income inc d_GGE d_OOP dsum* sh*_* doopsh dconsh dgdpc d_PHE dphegge dggegdp

save `tpf1', replace
save "`path'/DATA/Delta-OOP-CountryLevel", replace
********************************************************************************




********************************************************************************
*** Long run average annual changes
use `tpf', clear
keep if year==2000 | year==2022

keep wbcode wbname year oopcons* consgdp cooppc_usd cooppc_lcu consumptnpc_usd22 consumptnpc_lcu22 cgdpc_usd22 cgdpc_lcu22

rename cooppc_lcu OOPpc_lcu
rename consumptnpc_lcu22 CONSpc_lcu
rename cgdpc_lcu22 GDPpc_lcu

rename cooppc_usd OOPpc_usd
rename consumptnpc_usd22 CONSpc_usd
rename cgdpc_usd22 GDPpc_usd

foreach v of var oopcons* consgdp OOPpc_lcu CONSpc_lcu GDPpc_lcu OOPpc_usd CONSpc_usd GDPpc_usd {
	rename `v' `v'_
}

* Reshape dataset wide format
reshape wide oopcons*_ consgdp_ OOPpc_lcu_ CONSpc_lcu_ GDPpc_lcu_ OOPpc_usd_ CONSpc_usd_ GDPpc_usd_, i(wbcode wbname) j(year)
sort wbcode
save `tpf1', replace

use `tpf', clear
keep if year==2022
keep wbcode income wbregion
sort wbcode 
merge 1:1 wbcode using `tpf1'
tab _m
keep if _m==3
drop _m

gen inc = 1 if income=="Low income"
replace inc = 2 if income=="Lower middle income"
replace inc = 3 if income=="Upper middle income"
replace inc = 4 if income=="High income: nonOECD" | income=="High income: OECD"
la def inc 1 "LICs" 2 "LMICs" 3 "UMICs" 4 "HICs", modify
la val inc inc

collapse (p50) oopcons2* consgdp* OOPpc_lcu_* CONSpc_lcu_* GDPpc_lcu_*, by(inc)

gen d_OOP  = ((((OOPpc_lcu_2022/OOPpc_lcu_2000)^(1/(2022-2000)))-1)*100)
la var d_OOP "Average annual % change in OOP per capita (2000-2022)"
gen d_CONS  = ((((CONSpc_lcu_2022/CONSpc_lcu_2000)^(1/(2022-2000)))-1)*100)
la var d_OOP "Average annual % change in Consumption per capita (2000-2022)"
gen doopsh = ((((oopcons2_2022/oopcons2_2000)^(1/(2022-2000)))-1)*100)
la var doopsh "Average annual % change in OOP consumption share (2000-2022)"
gen dconsh = ((((consgdp_2022/consgdp_2000)^(1/(2022-2000)))-1)*100)
la var dconsh "Average annual % change in consumption share (2000-2022)"
gen dgdpc = ((((GDPpc_lcu_2022/GDPpc_lcu_2000)^(1/(2022-2000)))-1)*100)
la var dgdpc "Average annual % change in GDP per capita (2000-2022)"
gen dsum = doopsh+dconsh+dgdpc
la var dsum "Sum of component changes in D.OOP/cap"

gen sh_oopsh = (doopsh*100/dsum)
la var sh_oopsh "% OOP share of C"
gen sh_consh = (dconsh*100/dsum)
la var sh_consh "% C share of Y"
gen sh_gdpsh = (dgdpc*100/dsum)
la var sh_gdpsh "% GDP/cap"

order inc d_OOP d_PHE dsum doopsh dconsh dgdpc sh_oopsh sh_consh sh_gdpsh
********************************************************************************















********************************************************************************
use `tpf1', clear
gen count = 1
gen plus = d_OOP>d_CONS
collapse (median) oopcons_2000 oopcons_2022 d_OOP d_CONS (sum) count plus, by(inc)
*export excel using "`path'\TABLES\OOP-Share-2015-19.xls", sheet("raw_reg") cell(B2) firstrow(variables) sheetmodify

use `tpf1', clear
gen count = 1
gen plus = d_OOP>d_CONS
collapse (median) oopcons_2000 oopcons_2022 d_OOP d_CONS (sum) count plus
*export excel using "`path'\TABLES\OOP-Share-2015-19.xls", sheet("raw_glob") cell(B2) firstrow(variables) sheetmodify
********************************************************************************

********************************************************************************
use `tpf1', clear
gen high = d_OOP<=-5 | d_OOP>=10
replace high = 1 if d_OOP>=1 & d_CONS<=-1
gen pos = 12
replace pos = 7 if wbname=="Argentina"
replace pos = 6 if wbname=="Maldives"
replace pos = 7 if wbname=="Thailand"
replace pos = 7 if wbname=="Armenia"
replace pos = 3 if wbname=="Congo, Dem. Rep."
replace pos = 8 if wbname=="Cyprus"
replace pos = 7 if wbname=="Equatorial Guinea"
replace pos = 3 if wbname=="Mali"
replace pos = 2 if wbname=="Gambia, The"
replace pos = 2 if wbname=="Bahrain"
replace pos = 9 if wbname=="Australia"
replace pos = 9 if wbname=="Seychelles"
replace pos = 9 if wbname=="Chad"
replace pos = 2 if wbname=="Qatar"
replace pos = 7 if wbname=="Burkina Faso"

count if d_OOP>=d_CONS
local plus = r(N)
count if d_OOP<d_CONS
local min = r(N)

#delimit ;
twoway 
(scatter d_OOP d_CONS if income=="Low income", sort mcolor(orange) msize(small) msymbol(circle)) 
(scatter d_OOP d_CONS if income=="Low income" & high==1, sort mcolor(orange) msize(small) msymbol(circle) mlabel(wbname) mlabsize(vsmall) mlabcolor(orange) mlabvp(pos)) 

(scatter d_OOP d_CONS if income=="Lower middle income", sort mcolor(ebblue) msize(small) msymbol(circle)) 
(scatter d_OOP d_CONS if income=="Lower middle income" & high==1, sort mcolor(ebblue) msize(small) msymbol(circle) mlabel(wbname) mlabsize(vsmall) mlabcolor(ebblue) mlabvp(pos)) 

(scatter d_OOP d_CONS if income=="Upper middle income", sort mcolor(blue) msize(small) msymbol(circle)) 
(scatter d_OOP d_CONS if income=="Upper middle income" & high==1, sort mcolor(blue) msize(small) msymbol(circle) mlabel(wbname) mlabsize(vsmall) mlabcolor(blue) mlabvp(pos)) 

(scatter d_OOP d_CONS if income=="High income: nonOECD" | income=="High income: OECD", sort mcolor(maroon) msize(small) msymbol(circle)) 
(scatter d_OOP d_CONS if ((income=="High income: nonOECD" | income=="High income: OECD") & high==1), sort mcolor(maroon) msize(small) msymbol(circle) mlabel(wbname) mlabsize(vsmall) mlabcolor(maroon) mlabvp(pos)) 

(function y = x, range(-4 8) lcolor(navy) lwidth(medthick) lpattern(dash))
, 
ytitle("Average annual change in OOP (%)" "(2000-22)") 
ytitle(, size(small) margin(medium)) yline(0, lwidth(medthick) lpattern(dash) lcolor(black)) 
ylabel(-6(2)14, labsize(small) angle(horizontal) grid gmin gmax) 
xtitle("Average annual change in Consumption (%)" "(2000-22)") 
xtitle(, size(small) margin(medium)) xline(0, lwidth(medthick) lpattern(dash) lcolor(black)) 
xlabel(-4(1)8, labsize(small) grid gmin gmax)
legend(order(1 "LICs" 3 "LMICs" 5 "UMICs" 7 "HICs") rows(1) size(small)) 
scheme(s1color)
;
#delimit cr
*capture graph export "`path'/FIGURES/SCATTER-Deltas.png", replace width(3000)
********************************************************************************

text(-14 7 "DECREASING" "OOP SHARE (`min')", size(small) color(red%75))  
text(14 -5 "INCREASING" "OOP SHARE (`plus')", size(small) color(green%75))  

********************************************************************************
use `tpf1', clear
gen high = oopcons_2015>=5 | oopcons_2019>=5
gen pos = 12
replace pos = 3 if wbname=="Sudan"
replace pos = 3 if wbname=="Myanmar"
replace pos = 3 if wbname=="Iran, Islamic Rep."
replace pos = 3 if wbname=="Switzerland"
replace pos = 3 if wbname=="Guinea-Bissau"
replace pos = 10 if wbname=="Cambodia"
replace pos = 9 if wbname=="Uzbekistan"
replace pos = 5 if wbname=="Georgia"
replace pos = 7 if wbname=="Bulgaria"
replace pos = 2 if wbname=="Sierra Leone"

#delimit ;
twoway 
(scatter oopcons_2019 oopcons_2015 if income=="Low income", sort mcolor(orange) msize(medium) msymbol(circle_hollow)) 
(scatter oopcons_2019 oopcons_2015 if income=="Low income" & high==1, sort mcolor(orange) msize(medium) msymbol(circle_hollow) mlabel(wbname) mlabsize(vsmall) mlabcolor(orange) mlabvp(pos)) 

(scatter oopcons_2019 oopcons_2015 if income=="Lower middle income", sort mcolor(ebblue) msize(medium) msymbol(circle_hollow)) 
(scatter oopcons_2019 oopcons_2015 if income=="Lower middle income" & high==1, sort mcolor(ebblue) msize(medium) msymbol(circle_hollow) mlabel(wbname) mlabsize(vsmall) mlabcolor(ebblue) mlabvp(pos)) 

(scatter oopcons_2019 oopcons_2015 if income=="Upper middle income", sort mcolor(blue) msize(medium) msymbol(circle_hollow)) 
(scatter oopcons_2019 oopcons_2015 if income=="Upper middle income" & high==1, sort mcolor(blue) msize(medium) msymbol(circle_hollow) mlabel(wbname) mlabsize(vsmall) mlabcolor(blue) mlabvp(pos)) 

(scatter oopcons_2019 oopcons_2015 if income=="High income: nonOECD" | income=="High income: OECD", sort mcolor(maroon) msize(medium) msymbol(circle_hollow)) 
(scatter oopcons_2019 oopcons_2015 if ((income=="High income: nonOECD" | income=="High income: OECD") & high==1), sort mcolor(maroon) msize(medium) msymbol(circle_hollow) mlabel(wbname) mlabsize(vsmall) mlabcolor(maroon) mlabvp(pos)) 

(function y = x, range(0 14) lcolor(red%75) lwidth(medthick) lpattern(dash))
, 
ytitle("Share of OOP over consumption in 2019 (%)") 
ytitle(, size(small) margin(medium)) 
ylabel(0(2)14, labsize(small) angle(horizontal) grid gmin gmax) 
xtitle("Share of OOP over consumption in 2015 (%)") 
xtitle(, size(small) margin(medium)) 
xlabel(0(2)14, labsize(small) grid gmin gmax) 
legend(order(1 "LICs" 3 "LMICs" 5 "UMICs" 7 "HICs") rows(1) size(small)) 
scheme(s1color)
;
#delimit cr
capture graph export "`path'/FIGURES/SCATTER-OOP share-2015-19.png", replace width(3000)
********************************************************************************









