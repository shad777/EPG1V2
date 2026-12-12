/* cap input rows for the captured run */
options obs=100;

/* course tables from data/pg1v2.sas (sampled rows), created in the session work folder */
libname pg1 ".";

/* course table PG1.CLASS_BIRTHDATE, sampled rows from data/pg1v2.sas */
data PG1.CLASS_BIRTHDATE;
   attrib Name length=$8;
   attrib Sex length=$1;
   attrib Age length=8;
   attrib Height length=8;
   attrib Weight length=8;
   attrib Birthdate length=8;

   infile datalines dsd;
   input
      Name
      Sex
      Age
      Height
      Weight
      Birthdate
   ;
datalines4;
Alfred,M,14,69,112.5,16370
Alice,F,13,56.5,84,16756
Barbara,F,13,65.3,98,16451
Carol,F,14,62.8,102.5,16256
Henry,M,14,63.5,102.5,16406
James,M,12,57.3,83,16967
Jane,F,12,59.8,84.5,16873
Janet,F,15,62.5,112.5,15797
Jeffrey,M,13,62.5,84,16552
John,M,12,59,99.5,17036
Joyce,F,11,51.3,50.5,17169
Judy,F,14,64.3,90,16410
Louise,F,12,56.3,77,17021
Mary,F,15,66.5,112,15790
Philip,M,16,72,150,15665
Robert,M,12,64.8,128,16958
Ronald,M,15,67,133,15992
Thomas,M,11,57.5,85,17243
William,M,15,66.5,112,16067
;;;;
run;

/* course table PG1.STORM_FINAL, sampled rows from data/pg1v2.sas */
DATA PG1.STORM_FINAL;
   attrib Season 
      length=8
      format=BEST4. 
      informat=BEST4. ;
   attrib Name 
      length=$57
      format=$CHAR57. 
      informat=$CHAR57. ;
   attrib Basin 
      length=$2
      format=$CHAR2. 
      informat=$CHAR2. ;
   attrib BasinName 
      length=$14;
   attrib OceanCode 
      length=$2;
   attrib Ocean 
      length=$8;
   attrib StormType 
      length=$13;
   attrib MaxWindMPH 
      length=8
      format=BEST12. 
      informat=BEST12. ;
   attrib MaxWindKM 
      length=8
      format=3. ;
   attrib MinPressure 
      length=8
      format=BEST12. 
      informat=BEST12. ;
   attrib StartDate 
      length=8
      format=DATE9.;
   attrib EndDate 
      length=8
      format=DATE9. ;
   attrib StormLength 
      length=8;
   attrib Lat 
      length=8;
   attrib Lon 
      length=8;
INFILE DATALINES DSD;
INPUT 
   Season
   Name
   Basin
   BasinName
   OceanCode
   Ocean
   StormType
   MaxWindMPH
   MaxWindKM
   MinPressure
   StartDate
   EndDate
   StormLength
   Lat
   Lon
   ;
datalines4;
2017,"ALFRED","SI","South Indian","I","Indian","",50,80.467,994,20866,20872,6,,
2017,"DAHLIA","SI","South Indian","I","Indian","",60,96.5604,985,21147,21158,11,,
2016,"LIONROCK","WP","West Pacific","P","Pacific","Extratropical",104,167.37136,940,20683,20696,13,27.7,137.9
2015,"FUNDI","SI","South Indian","I","Indian","Tropical",63,101.38842,978,20124,20130,6,-30.6,44.4
2015,"KILO","WP","West Pacific","P","Pacific","Extratropical",92,148.05928,950,20333,20344,11,24,179.8
2014,"GUITO","SI","South Indian","I","Indian","Extratropical",69,111.04446,980,19771,19778,7,-23.4,39
2014,"SIMON","EP","East Pacific","P","Pacific","Disturbance",132,212.43288,946,19996,20005,9,21,-115.6
2013,"DALILA","EP","East Pacific","P","Pacific","Disturbance",81,130.35654,984,19537,19547,10,18.4,-107
2013,"HAIYAN","WP","West Pacific","P","Pacific","Tropical",144,231.74496,895,19665,19673,8,10.2,129.1
2012,"HELENE","NA","North Atlantic","A","Atlantic","Disturbance",46,74.02964,1004,19214,19224,10,20.3,-95.9
2011,"ZAKA","SP","South Pacific","P","Pacific","Not Reported",58,93.34172,985,18663,18666,3,-25.7,-177.2
2011,"HILARY","EP","East Pacific","P","Pacific","Disturbance",144,231.74496,942,18891,18903,12,16.2,-102.7
2010,"DARBY","EP","East Pacific","P","Pacific","Disturbance",121,194.73014,959,18433,18442,9,13.6,-101.3
2009,"CHARLOTTE","SP","South Pacific","P","Pacific","Not Reported",52,83.68568,986,17907,17909,2,-16.15,140.6
2009,"KEVIN","EP","East Pacific","P","Pacific","Disturbance",52,83.68568,1000,18136,18146,10,13.9,-122
2008,"PANCHO","SI","South Indian","I","Indian","Not Reported",109,175.41806,934,17614,17621,7,-19.32,105.8
2008,"ODILE","EP","East Pacific","P","Pacific","Disturbance",58,93.34172,997,17813,17818,5,13.8,-96.2
2007,"FOUR","EP","East Pacific","P","Pacific","Disturbance",35,56.3269,1006,17356,17358,2,17,-118.6
2006,"URMIL","SP","South Pacific","P","Pacific","Not Reported",69,111.04446,975,16814,16816,2,-19.8,-172.8
2006,"LANE","EP","East Pacific","P","Pacific","Tropical",127,204.38618,952,17057,17061,4,23.1,-107.1
2005,"SHEILA","SP","South Pacific","P","Pacific","Not Reported",46,74.02964,990,16546,16549,3,-19.4,-166.6
2005,"OTIS","EP","East Pacific","P","Pacific","Disturbance",104,167.37136,970,16707,16714,7,21.6,-111.5
2004,"CELIA","EP","East Pacific","P","Pacific","Disturbance",86,138.40324,981,16271,16278,7,16.3,-121.5
2003,"EBULA","SI","South Indian","I","Indian","Tropical",72,115.87248,972,15712,15720,8,-19,70.3
2003,"JIMENA","EP","East Pacific","P","Pacific","Tropical",104,167.37136,970,15945,15953,8,17.3,-142.9
2002,"NOGURI","WP","West Pacific","P","Pacific","Tropical",69,111.04446,975,15495,15502,7,23.3,124.8
2001,"TERRI","SI","South Indian","I","Indian","Not Reported",69,111.04446,975,15003,15006,3,-17.4,119.6
2001,"HUMBERTO","NA","North Atlantic","A","Atlantic","Tropical",104,167.37136,970,15239,15245,6,41,-59.2
2000,"DAMREY","WP","West Pacific","P","Pacific","Extratropical",104,167.37136,930,14734,14746,12,16.4,134.4
2000,"PAUL","EP","East Pacific","P","Pacific","Tropical",46,74.02964,1003,14908,14912,4,10.3,-116.7
1999,"VIRGIL","WP","West Pacific","P","Pacific","Tropical",58,93.34172,994,14479,14485,6,26.5,143.8
1998,"GEMMA","SI","South Indian","I","Indian","Tropical",52,83.68568,985,13975,13985,10,-14.8,72.2
1997,"DANIELLA","SI","South Indian","I","Indian","Tropical",115,185.0741,915,13477,13494,17,-14.4,56.1
1997,"WINNIE(-)1","WP","West Pacific","P","Pacific","Extratropical",115,185.0741,915,13732,13751,19,18.1,144.9
1996,"BETI","SP","South Pacific","P","Pacific","Not Reported",104,167.37136,935,13229,13241,12,-20.7,165
1996,"MARCO","NA","North Atlantic","A","Atlantic","Tropical",75,120.7005,983,13466,13479,13,13.8,-78.5
1995,"MARK","WP","West Pacific","P","Pacific","Extratropical",75,120.7005,985,13024,13028,4,33.3,158.8
1994,"VIVIENNE","SI","South Indian","I","Indian","Not Reported",98,157.71532,955,12514,12520,6,-12.5,121
1994,"ROSA","EP","East Pacific","P","Pacific","Tropical",104,167.37136,974,12699,12706,7,19.8,-107.5
1993,"PERCY","WP","West Pacific","P","Pacific","Extratropical",69,111.04446,975,12261,12266,5,27.6,128.7
1992,"MARK","SP","South Pacific","P","Pacific","Not Reported",63,101.38842,980,11694,11697,3,-13.3,141.1
1992,"SIBYL","WP","West Pacific","P","Pacific","Extratropical",98,157.71532,940,11935,11949,14,24.9,160.8
1991,"LISA","SP","South Pacific","P","Pacific","Not Reported",69,111.04446,972,11449,11461,12,-15.2,155.7
1990,"ROSITA","SI","South Indian","I","Indian","Not Reported",52,83.68568,988,10961,10974,13,-13.9,102.2
1990,"KENNA","EP","East Pacific","P","Pacific","Tropical",86,138.40324,980,11190,11199,9,15.8,-129.3
1989,"IVY","SP","South Pacific","P","Pacific","Not Reported",86,138.40324,960,10646,10654,8,-20.5,170.3
1989,"SARAH(-)1","WP","West Pacific","P","Pacific","Tropical",92,148.05928,950,10840,10849,9,22.7,122.8
1988,"FABIO","EP","East Pacific","P","Pacific","Tropical",138,222.08892,943,10436,10448,12,14.7,-143.8
1987,"DAMIEN","SI","South Indian","I","Indian","Not Reported",58,93.34172,980,9891,9901,10,-16.6,122
1987,"JUNE","WP","West Pacific","P","Pacific","Tropical",52,83.68568,992,10132,10136,4,28.3,149.3
1986,"PEGGY","WP","West Pacific","P","Pacific","Tropical",127,204.38618,900,9677,9689,12,16.4,131.8
1985,"ODETTE","SP","South Pacific","P","Pacific","Not Reported",115,185.0741,930,9147,9152,5,-16.3,158.5
1985,"RUBY","WP","West Pacific","P","Pacific","Extratropical",63,101.38842,985,9369,9378,9,25.5,143.8
1984,"CHLOE","SI","South Indian","I","Indian","Not Reported",104,167.37136,955,8821,8828,7,-19.5,118.3
1984,"NINA","WP","West Pacific","P","Pacific","Extratropical",52,83.68568,992,9036,9041,5,34.9,156.2
1983,"VERA","WP","West Pacific","P","Pacific","Tropical",86,138.40324,965,8591,8600,9,19,112.2
1982,"ABIGAIL","SP","South Pacific","P","Pacific","Not Reported",81,130.35654,965,8057,8073,16,-19.9,162
1982,"CHRIS","NA","North Atlantic","A","Atlantic","Tropical",63,101.38842,994,8287,8290,3,29.8,-93.8
1981,"GERALD(-)1","WP","West Pacific","P","Pacific","Tropical",69,111.04446,980,7775,7783,8,8.3,146.6
1981,"IRMA","WP","West Pacific","P","Pacific","Extratropical",127,204.38618,905,7992,8001,9,13.1,134.4
;;;;
RUN;

