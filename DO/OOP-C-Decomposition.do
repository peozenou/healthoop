********************************************************************************
clear
tempfile tpf tpf1 tpf2
local path "C:\Users\wb380712\OneDrive - WBG\00_DATASPACE-WB\GMR 23\STATA"

use "C:\Users\wb380712\WBG\Eko Setyo Pambudi - Database\LatestMasterFile\hfgsg-master-apr-2023.dta", clear 
order wbcode year
save `tpf', replace

order gdp_deflator_ghed wbcode year ooppc_lcu cooppc_lcu cpi consumptiongdp cgdpc_lcu20_imf cgdpc_lcu_ghed
********************************************************************************

********************************************************************************
*** CONSTANT OOP IN LCU (2020) 
* --> defined in database with cooppc_lcu 
********************************************************************************

/*
gen x1=gdp_deflator_ghed if year==2020
egen x2=mean(x1), by(wbcode)
gen pcpi2020=gdp_deflator_ghed/x2
drop x1 x2

gen ooppc_lcu=(oop_lcu*1000000)/(pop_ghed*1000)
label var ooppc_lcu "Out-of-Pocket Expenditure (OOPS) per Capita in LCU, WHO-GHED"
note ooppc_lcu: Source: Authors' calculations using data from WHO Global Health Expenditure Database

gen cooppc_lcu=ooppc_lcu/pcpi2020
label var cooppc_lcu "OOPS per capita (constant 2020 LCU), WHO-GHED"
note cooppc_lcu: Source: Authors' calculations using data from WHO Global Health Expenditure Database

*/
 ********************************************************************************
 
********************************************************************************
*** CONSTANT CONS IN LCU (2020) 
********************************************************************************
* --> Construct from (i) consumptiongdp and cgdpc_lcu20_imf
gen cconspc_lcu=(consumptiongdp/100)*cgdpc_lcu20_imf
la var cconspc_lcu "Real HHs and NPISHs final consumption expenditure (Constant 2020 LCU)"
********************************************************************************

********************************************************************************
*** OOP SHARE 
********************************************************************************
gen  oopcons = (cooppc_lcu*100/cconspc_lcu)
la var oopcons "Aggregate share of OOP over consumption"
********************************************************************************

********************************************************************************
*** ANALYZE BUDGET SHARE DYNAMICS
keep wbcode wbname year oopcons oopche chegdp cooppc_lcu cconspc_lcu consumptiongdp finalconsgdp cgdpc_lcu20_imf
order wbcode wbname year oopcons oopche chegdp cooppc_lcu cconspc_lcu consumptiongdp finalconsgdp cgdpc_lcu20_imf

keep if year==2015 | year==2019
bysort wbcode: gen check = (year==2015 & oopcons!=.)
replace check = 1 if (year==2019 & oopcons!=.)
bysort wbcode: egen CHECK = sum(check)
keep if CHECK==2
drop check CHECK
distinct wbcode

keep wbcode wbname year oopcons cooppc_lcu cconspc_lcu
foreach v of var oopcons cooppc_lcu cconspc_lcu {
	rename `v' `v'_
}
reshape wide oopcons_ cooppc_lcu_ cconspc_lcu_, i(wbcode wbname) j(year)
sort wbcode
save `tpf1', replace

use `tpf', clear
keep if year==2019
keep wbcode income wbregion
sort wbcode 
merge 1:1 wbcode using `tpf1'
tab _m
keep if _m==3
drop _m

gen d_OOP  = ((((cooppc_lcu_2019/cooppc_lcu_2015)^(1/(2019-2015)))-1)*100)
gen d_CONS = ((((cconspc_lcu_2019/cconspc_lcu_2015)^(1/(2019-2015)))-1)*100)

gen inc = 1 if income=="Low income"
replace inc = 2 if income=="Lower middle income"
replace inc = 3 if income=="Upper middle income"
replace inc = 4 if income=="High income: nonOECD" | income=="High income: OECD"
la def inc 1 "LICs" 2 "LMICs" 3 "UMICs" 4 "HICs"
la val inc inc

save `tpf1', replace
********************************************************************************

********************************************************************************
use `tpf1', clear
gen count = 1
gen plus = d_OOP>d_CONS
collapse (median) oopcons_2015 oopcons_2019 d_OOP d_CONS (sum) count plus, by(inc)
export excel using "`path'\TABLES\OOP-Share-2015-19.xls", sheet("raw_reg") cell(B2) firstrow(variables) sheetmodify

use `tpf1', clear
gen count = 1
gen plus = d_OOP>d_CONS
collapse (median) oopcons_2015 oopcons_2019 d_OOP d_CONS (sum) count plus
export excel using "`path'\TABLES\OOP-Share-2015-19.xls", sheet("raw_glob") cell(B2) firstrow(variables) sheetmodify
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
(scatteri -30 -14 -30 0, bcolor(red*.1) recast(area)) 
(scatteri 25 0.01 25 14, bcolor(green*.1) recast(area)) 
(scatteri -30 -14 0 -0.09, bcolor(red*.1) recast(area)) 
(scatteri 25 -14 25 -0.09, bcolor(green*.1) recast(area)) 
(scatteri -14 -14 0 0, bcolor(green*.1) recast(area)) 
(scatteri 0.1 0.1 14 14, bcolor(red*.1) recast(area)) 
(scatteri -30 0.1 -30 14, bcolor(red*.1) recast(area)) 

(scatter d_OOP d_CONS if income=="Low income", sort mcolor(orange) msize(small) msymbol(circle)) 
(scatter d_OOP d_CONS if income=="Low income" & high==1, sort mcolor(orange) msize(small) msymbol(circle) mlabel(wbname) mlabsize(vsmall) mlabcolor(orange) mlabvp(pos)) 

(scatter d_OOP d_CONS if income=="Lower middle income", sort mcolor(ebblue) msize(small) msymbol(circle)) 
(scatter d_OOP d_CONS if income=="Lower middle income" & high==1, sort mcolor(ebblue) msize(small) msymbol(circle) mlabel(wbname) mlabsize(vsmall) mlabcolor(ebblue) mlabvp(pos)) 

(scatter d_OOP d_CONS if income=="Upper middle income", sort mcolor(blue) msize(small) msymbol(circle)) 
(scatter d_OOP d_CONS if income=="Upper middle income" & high==1, sort mcolor(blue) msize(small) msymbol(circle) mlabel(wbname) mlabsize(vsmall) mlabcolor(blue) mlabvp(pos)) 

(scatter d_OOP d_CONS if income=="High income: nonOECD" | income=="High income: OECD", sort mcolor(maroon) msize(small) msymbol(circle)) 
(scatter d_OOP d_CONS if ((income=="High income: nonOECD" | income=="High income: OECD") & high==1), sort mcolor(maroon) msize(small) msymbol(circle) mlabel(wbname) mlabsize(vsmall) mlabcolor(maroon) mlabvp(pos)) 

(function y = x, range(-14 14) lcolor(navy) lwidth(medthick) lpattern(dash))
, 
ytitle("Average annual change in OOP (%)" "(2015-19)") 
ytitle(, size(small) margin(medium)) yline(0, lwidth(medthick) lpattern(dash) lcolor(black)) 
ylabel(-30(5)25, labsize(small) angle(horizontal) grid gmin gmax) 
xtitle("Average annual change in Consumption (%)" "(2015-19)") 
xtitle(, size(small) margin(medium)) xline(0, lwidth(medthick) lpattern(dash) lcolor(black)) 
xlabel(-14(2)14, labsize(small) grid gmin gmax)
legend(order(8 "LICs" 10 "LMICs" 12 "UMICs" 14 "HICs") rows(1) size(small)) 
scheme(s1color)
text(-25 10 "DECREASING" "OOP SHARE (`min')", size(small) color(red%75))  
text(20 -10 "INCREASING" "OOP SHARE (`plus')", size(small) color(green%75))  

;
#delimit cr
capture graph export "`path'/FIGURES/SCATTER-Deltas.png", replace width(3000)
********************************************************************************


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









