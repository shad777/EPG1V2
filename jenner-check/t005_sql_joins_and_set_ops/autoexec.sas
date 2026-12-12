/* cap input rows for the captured run */
options obs=100;

/* course tables from data/pg1v2.sas (sampled rows), created in the session work folder */
libname pg1 ".";

/* course table PG1.CLASS_TEACHERS, sampled rows from data/pg1v2.sas */
data PG1.CLASS_TEACHERS;
   attrib Name length=$8;
   attrib Grade length=8;
   attrib Teacher length=$12;

   infile datalines dsd;
   input
      Name
      Grade
      Teacher
   ;
datalines4;
Alfred,8,Thomas
Alice,7,Evans
Barbara,6,Smith
Carol,8,Thomas
Henry,8,Thomas
James,6,Smith
Jane,5,Garcia
Janet,9,Jones
Jeffrey,7,Evans
John,6,Smith
Joyce,5,Garcia
Judy,8,Thomas
Louise,6,Smith
Mary,9,Jones
Philip,10,Williams
Robert,7,Evans
Ronald,10,Williams
Thomas,6,Smith
William,9,Jones
;;;;
run;

/* course table PG1.CLASS_UPDATE, sampled rows from data/pg1v2.sas */
data PG1.CLASS_UPDATE;
   attrib Name length=$8;
   attrib Sex length=$1;
   attrib Age length=8;
   attrib Height length=8;
   attrib Weight length=8;

   infile datalines dsd;
   input
      Name
      Sex
      Age
      Height
      Weight
   ;
datalines4;
Alfred,M,14,69,112.5
Alice,F,13,56.5,84
Barbara,F,13,65.3,98
David,M,11,55.3,73
Henry,M,14,63.5,102.5
James,M,12,57.3,83
Jane,F,12,59.8,84.5
Janet,F,15,62.5,112.5
Jeffrey,M,13,62.5,84
John,M,12,59,99.5
Joyce,F,11,51.3,50.5
Judy,F,14,64.3,90
Louise,F,12,56.3,77
Mary,F,15,66.5,112
Philip,M,16,72,150
Robert,M,12,64.8,128
Ronald,M,15,67,133
Thomas,M,11,57.5,85
William,M,15,66.5,112
;;;;
run;

/* course table PG1.STORM_SUMMARY, sampled rows from data/pg1v2.sas */
DATA PG1.STORM_SUMMARY;
   attrib Season 
      length=8;
   attrib Name 
      length=$57;
   attrib Basin 
      length=$2;
   attrib Type 
      length=$2;
   attrib MaxWindMPH 
      length=8;
   attrib MinPressure 
      length=8;
   attrib StartDate 
      length=8
      format=DATE9. ;
   attrib EndDate 
      length=8
      format=DATE9. ;
   attrib Hem_NS 
      length=$1;
   attrib Hem_EW 
      length=$1;
   attrib Lat 
      length=8;
   attrib Lon 
      length=8;
INFILE DATALINES DSD;
INPUT 
   Season
   Name
   Basin
   Type
   MaxWindMPH
   MinPressure
   StartDate
   EndDate
   Hem_NS
   Hem_EW
   Lat
   Lon
   ;
datalines4;
1980,"","na","TS",35,,7503,7627,"N","W",25.7,-91.2
1980,"KARL","NA","ET",86,985,7634,7637,"N","W",37,-44.2
1981,"DIANA","SI","TS",,,7656,7658,"S","E",-9.7,103.7
1981,"MAX","SI","NR",98,960,7738,7748,"S","E",-12.4,118.9
1982,"GILMA","EP","TS",127,,8242,8249,"N","W",15.7,-135.8
1983,"BARBARA","EP","TS",132,,8560,8569,"N","W",13.5,-111.5
1983,"PERCY","WP","TS",81,970,8722,8729,"N","E",7.3,111.4
1984,"EDOUARD","NA","TS",63,998,9023,9024,"N","W",20.3,-95.8
1984,"ROY","WP","TS",46,996,9048,9053,"N","E",14.9,143.3
1985,"HAL","WP","ET",92,960,9301,9309,"N","E",18.6,122.8
1985,"WINONA","WP","ET",52,990,9392,9398,"N","E",19.3,111.7
1986,"LEX","WP","TS",58,994,9832,9838,"N","E",9.3,159.8
1987,"DINAH","WP","ET",115,915,10093,10107,"N","E",17.8,130.3
1987,"YALI","SP","NR",75,970,9927,9931,"S","E",-17.5,163.5
1988,"JOHN","EP","TS",40,1004,10455,10460,"N","W",19.1,-107.8
1989,"ELSIE","WP","TS",115,915,10878,10887,"N","E",16.2,125.1
1989,"NANCY","WP","ET",81,965,10815,10822,"N","E",29.1,154.1
1990,"HATTIE","WP","ET",92,950,11230,11239,"N","E",24.6,128.3
1990,"WALTER","SI","TS",106,927,11019,11043,"S","E",-18,79.4
1991,"LINDA","EP","TS",121,957,11598,11608,"N","W",16.7,-108.6
1992,"DAVILIA","SI","TS",45,988,11734,11743,"S","E",-21.2,72
1992,"POLLY(3)","WP","ET",63,975,11927,11935,"N","E",23.6,122.3
1993,"GREG","EP","TS",132,948,12280,12293,"N","W",18.2,-115.8
1994,"","NA","NR",35,,12619,12691,"N","W",33,-79.1
1994,"NADIA","SI","TS",109,925,12493,12509,"S","E",-12.8,55.4
1995,"BARRY","NA","TS",69,989,12969,12974,"N","W",33.2,-70.2
1995,"ROXANNE","NA","TS",115,956,13063,13077,"N","W",20,-86.7
1996,"FLOSSY","SI","TS",92,945,13204,13214,"S","E",-16.9,66.2
1997,"CARLOS","EP","NR",35,,13686,13689,"N","W",14.4,-117.2
1997,"MARIE","WP","ET",75,965,13661,13667,"N","E",22,160.3
1998,"FRANK","EP","TS",46,1001,14097,14101,"N","W",25.4,-113.3
1998,"ZEB","WP","ET",127,900,14162,14172,"N","E",16.2,123.8
1999,"KATRINA","NA","TS",40,999,14545,14549,"N","W",13.2,-82.9
2000,"GLORIA","SI","TS",58,985,14667,14679,"S","E",-14.2,50.1
2000,"TS17S","SI","TS",35,998,14669,14679,"S","E",-13.3,87.5
2001,"KIKO","EP","TS",75,990,15239,15243,"N","W",18.2,-123.3
2002,"CHATAAN","WP","ET",109,930,15519,15534,"N","E",21.6,133.7
2002,"PONGSONA","WP","ET",104,940,15676,15685,"N","E",14.4,144.6
2003,"HAPE","SI","TS",92,960,15743,15752,"S","E",-17,68.2
2004,"AGATHA","EP","DS",58,997,16213,16217,"N","W",17.1,-109.9
2004,"MEGI","WP","ET",75,970,16297,16305,"N","E",28.4,125.3
2005,"FERNANDA","EP","DS",86,978,16657,16665,"N","W",17.9,-122.6
2005,"RAYMOND","SI","NR",52,985,16435,16446,"S","E",-14.2,123.2
2006,"ERNESTO","NA","ET",75,985,17037,17048,"N","W",16.9,-72.7
2007,"","NI","NR",40,986,17342,17343,"N","E",23.5,66
2007,"KAREN","NA","DS",75,988,17434,17438,"N","W",11.7,-42.4
2008,"ELNUS","SI","ET",40,995,17529,17536,"S","E",-19,41
2008,"NONAME","SI","NR",46,992,17376,17378,"S","E",-10.4,90.4
2009,"FREDDY","SI","NR",52,992,17931,17941,"S","E",-16.08,110.28
2009,"SOUDELOR","WP","TS",40,992,18087,18090,"N","E",19.8,115.4
2010,"MAGDA","SI","NR",81,975,18280,18286,"S","E",-15.6,124.5
2011,"CARLOS","SI","NR",75,969,18672,18685,"S","E",-25.43,107.6
2011,"TASHA","SP","NR",46,993,18620,18621,"S","E",-17,146.2
2012,"HELENE","NA","DS",46,1004,19214,19224,"N","W",20.3,-95.9
2013,"ANAIS","SI","TS",115,945,19276,19285,"S","E",-11.4,65.8
2013,"LORENZO","NA","DS",52,1000,19652,19657,"N","W",29.4,-52.4
2014,"BORIS","EP","DS",46,998,19875,19878,"N","W",14.9,-94.1
2014,"MATMO","WP","ET",81,965,19920,19930,"N","E",16.2,127.3
2015,"ELEVEN","EP","DS",35,1003,20316,20320,"N","W",16.5,-112.9
2015,"NORA","EP","DS",69,993,20370,20376,"N","W",12.2,-142.7
;;;;
RUN;

