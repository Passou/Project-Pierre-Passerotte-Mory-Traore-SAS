/* Sample rows taken from CLIENTS1.txt / CONTRATS1.txt replace the PROC IMPORT steps */
libname stat '.';
data Stat.Clients;
  infile datalines dlm='09'x dsd truncover;
  input nusoc cdepso cvilso $ sexsoc bgesso aadhso anaiso mnaiso jnaiso cspsoc consoc $ qualso $ sitpav $ asaiso msaiso jsaiso sitmat $ nbenf accmai accsms;
datalines;
600007	60	170	1	138	2010	1945	12	28	61	M01	N	N	2019	3	28	O	0	1	0
600010	92	190	1	90	2010	1964	2	11	14	M01	N	N	2020	1	16	N	0	1	1
600011	51	450	1	151	2010	1990	7	16	40	M01A03A03A03A02	N	N	2020	2	4	N	0	1	1
600012	56	500	1	46	2010	1981	8	28	40	M01M03M01M03M01C01	N	N	2019	3	28	O	0	1	1
600014	64	320	1	104	2010	1992	7	5	62	M03M02A01A01	N	N	2020	7	23	N	0	1	1
600017	86	150	1	113	2010	1985	9	29	50	M01A01M01	N	S	2019	3	28	O	0	1	1
600018	69	210	1	53	2010	1981	4	13	20	M01M03C03M01	N	N	2019	3	28	O	0	1	1
600020	41	130	1	84	2010	1989	12	4	40	M01	N	N	2019	3	28	N	0	2	0
600021	50	110	1	111	2010	1989	1	26	20	M03M03M03M03A03M03M03M01M01	N	N	2020	2	10	O	0	1	1
600027	6	270	1	17	2010	1960	3	13	40	M01A03	N	N	2019	3	28	O	0	1	1
600034	80	160	1	138	2010	1975	12	20	40	M01M03	N	N	2020	2	20	N	0	1	1
600036	62	950	1	166	2010	1990	7	13	80	M03M03M03M02M02M03M01	N	N	2019	3	28	NC	0	1	1
600052	75	3	1	92	2010	1978	1	1	40	M01	N	N	2019	3	28	N	0	0	1
600057	35	133	1	46	2010	1992	3	23	62	M03M03M01	N	R	2019	3	28	N	0	1	1
600062	46	100	2	118	2010	1970	12	19	20	A01M01	N	N	2019	3	28	N	0	1	1
600070	95	340	1	90	2010	1972	8	11	80	M03M03M03M01C01M03C03	F	N	2019	3	28	O	0	1	1
600074	24	0	1	105	2010	1951	7	23	61	M01	N	S	2019	3	28	N	0	1	1
600078	83	740	2	30	2010	1961	9	17	14	M01A01	N	N	2020	2	16	O	0	1	1
600079	6	200	2	41	2010	1986	11	18	80	M01A03	N	N	2019	3	28	N	0	1	1
600084	34	660	1	11	2010	1975	2	15	30	M03M03M01	N	N	2019	3	28	O	0	1	1
600091	34	790	1	11	2010	1978	9	5	40	M03M03M01	N	N	2019	3	28	O	0	1	2
600095	69	3	2	51	2010	1957	9	24	40	A03M00M01A01A03M03M03M01	N	N	2019	3	28	N	0	1	1
600096	23	140	1	105	2010	1960	7	31	12	M01	N	N	2019	3	28	O	0	1	0
600100	13	2	1	33	2010	1976	6	12	40	C01	N	S	2019	3	28	O	0	0	1
;
run;
data Stat.Contrats;
  infile datalines dlm='09'x dsd truncover;
  input nusoc nucon cateco $ usagco g01co g02co g03co g04co g05co g06co g07co g08co g09co g10co g11co g12co g13co g14co g15co g16co g17co g18co g19co g21co g22co g23co g24co g25co g26co g27co g28co form classe $ bomaco fracco $ cylin apcomm $ pf utimot $ acircu mcircu prmaco aefdco mefdco jefdco idpaco;
datalines;
600007	1	M	0	1	1	1	1	1	1	0	0	0	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	3	4N	0.50	A	125	VARADERO	1	TMR	2006	1	187.85	2010	11	12	
600010	1	M	0	1	1	1	1	1	1	0	0	1	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	5	4N	0.50	A	675	STREET TRIPLE R	7	SB	2010	11	1134.54	2010	11	16	
600011	2	A	0	1	1	1	1	1	1	0	0	0	0	0	0	0	1	0	0	1	0	1	1	0	0	0	0	0	0	0	3	1	0.95	A	0	CLIO	6		2001	1	993.87	2011	1	3	
600011	3	A	0	1	1	0	0	0	0	0	0	0	0	0	0	0	1	0	0	0	0	1	1	0	0	0	0	0	0	0	2	1	0.95	M	0	CLIO	6		2001	10	938.41	2012	3	5	
600011	4	A	0	1	1	1	1	1	1	0	0	0	0	0	0	0	1	0	0	1	0	1	1	0	0	0	0	0	0	0	3	4	0.80	M	0	CLIO	6		1999	8	597.75	2014	10	1	
600011	5	A	0	1	1	0	0	0	0	0	0	0	0	0	0	0	1	0	0	0	0	1	1	0	0	0	0	0	0	0	2	4	0.76	M	0	CLIO	4		2004	11	402.94	2016	9	27	
600012	1	M	0	1	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	1	0	0	0	0	1	0	0	2	6	0.64	A	750	GSX-R	7	SS	1985	5	257.99	2011	1	1	
600012	2	M	0	1	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	1	0	0	0	0	1	0	0	2	7	0.50	A	750	CB-C	7	CU	1981	1	173.42	2012	5	16	
600012	3	M	0	1	1	0	0	0	0	0	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	0	0	0	2	3	1.00	A	750	VFR-F	7	ST	1996	1	0.00	2013	4	8	
600012	4	M	0	1	1	1	1	1	1	0	1	0	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	3	3	0.57	A	600	BANDIT	6	BS	2000	1	266.00	2014	9	5	
600012	5	M	0	1	1	0	0	0	0	0	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	0	0	2	4	0.50	A	650	SV-N	7	BS	2006	5	372.68	2017	10	4	
600012	8	C	0	1	1	0	0	0	0	0	0	0	0	0	0	2	0	0	1	0	0	1	1	0	0	0	0	1	0	0	2	0	1.00	A	50	BB3SP	0	B	1975	1	0.00	2020	3	9	
600014	1	M	0	1	1	1	1	1	1	0	0	0	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	3	3	0.95	A	750	Z 750-N IE 34CV	7	SB	2007	6	652.82	2010	11	12	
600014	2	M	0	1	1	1	1	1	1	0	1	1	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	5	4	0.76	A	800	Z800	8	SB	2014	1	689.37	2015	5	15	
600014	5	A	1	1	1	1	1	1	1	0	0	1	0	0	0	0	1	0	0	0	0	1	1	0	0	0	0	0	0	0	5	3	0.57	M	0	DUSTER	6		2017	7	0.00	2019	11	22	
600014	6	A	0	1	1	1	1	1	1	0	0	0	0	0	0	0	1	0	0	1	0	1	1	0	0	0	0	0	0	0	3	3	0.57	M	0	BOXER	7		2002	1	0.00	2020	2	6	
600017	1	M	0	1	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	1	0	0	0	0	1	0	0	2	3	0.76	M	900	SPEED TRIPLE	9	BS	1994	1	418.37	2010	11	15	
600017	2	A	0	1	1	0	0	0	0	0	0	0	0	0	0	0	1	0	0	0	0	1	1	0	0	0	0	0	0	0	2	4	0.76	M	0	R4	4		1982	1	236.54	2011	2	22	
600018	1	M	0	1	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	1	0	0	0	0	1	0	0	2	0	1.00	M	450	CRE-F MTT1	5	EN	2007	12	169.84	2010	11	11	
600018	2	M	0	1	1	0	0	0	0	0	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	0	0	0	2	0	1.00	M	250	EXC-F MTT1	3	EN	2007	5	71.46	2012	8	16	
600018	3	C	0	1	1	0	0	0	0	0	0	0	0	0	0	1	0	0	0	0	0	1	1	0	0	0	0	0	0	0	2	0	1.00	M	50	ELYSTAR	0	SCG	2010	9	285.36	2016	5	13	
600018	6	M	0	1	1	1	1	1	1	0	1	1	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	5	7	0.50	M	750	Z 750-N IE LIMITED EDITION	7	SB	2012	10	0.00	2020	7	4	
600020	1	M	0	1	1	1	1	1	1	0	0	0	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	3	2	0.90	A	330	QUAD TRAIL BOSS	4	QM2	2004	6	501.22	2010	11	10	
600021	8	M	6	1	1	0	0	0	0	0	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	0	0	0	2	3	1.00	M	250	CB	3	B	1975	12	45.67	2018	8	27	
600021	1	M	0	1	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	1	0	0	0	0	1	0	0	2	0	1.00	M	125	CM-T	1	CU	1980	3	343.19	2010	11	15	
600021	2	M	0	1	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	1	0	0	0	0	1	0	0	2	2	1.00	A	600	TRANSALP	6	TMR	1999	11	543.90	2012	4	29	
600021	3	M	0	1	1	1	1	1	1	0	1	0	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	3	3	1.05	M	750	VFR-F	7	ST	1994	1	491.31	2015	2	16	
600021	5	A	0	1	1	1	1	1	1	0	0	0	0	0	0	0	1	0	0	1	0	1	1	0	0	0	0	0	0	0	3	5	0.68	M	0	PASSAT	5		1994	3	478.41	2016	5	18	
600021	6	M	0	1	1	0	0	0	0	0	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	0	0	2	3	0.80	M	600	TRANSALP	6	TMR	1999	11	254.60	2016	11	29	
600021	11	M	0	1	1	1	1	1	1	0	1	1	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	5	5	0.72	M	1100	CB 1100 RS	10	B	2017	5	0.00	2019	7	28	
600027	1	M	0	1	1	1	1	1	1	0	0	0	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	3	4N	0.50	A	125	AZTRAL GTX	1	SCG	2009	10	223.12	2010	11	9	
600027	2	A	0	1	1	0	0	0	0	0	0	0	0	0	0	0	1	0	0	0	0	1	1	0	0	0	0	0	0	0	2	0	1.00	A	0	C1	4		2006	7	1032.06	2017	10	7	
600034	1	M	0	1	1	1	1	1	1	0	0	1	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	5	6	0.50	M	600	GSR 34CV	6	SB	2007	8	515.43	2010	11	15	
600036	1	M	0	1	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	1	0	0	0	0	1	0	0	2	2	0.90	M	650	SV-S 34CV	7	SS	2007	7	518.90	2010	11	26	
600036	2	M	0	1	1	1	1	1	1	0	1	0	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	3	3	0.76	A	1000	GSX-R IE	9	HYS	2005	1	831.60	2014	3	29	
600036	3	M	0	1	1	1	1	1	1	0	1	0	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	3	3	0.60	M	1000	SV-N	9	SB	2004	10	410.13	2016	8	8	
600036	4	M	0	1	1	0	0	0	0	0	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	0	0	2	6	0.60	M	650	SV-S	7	SS	2001	8	294.59	2017	4	30	
600036	5	M	0	1	1	1	1	1	1	0	1	0	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	3	3	0.60	M	450	WR-F	5	EN	2005	1	210.22	2017	11	3	
600036	8	M	0	1	1	1	1	1	1	0	1	0	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	3	4	0.57	M	675	DAYTONA	7	HYS	2007	1	0.00	2019	9	2	
600036	9	M	0	1	1	1	1	1	1	0	1	0	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	3	4	0.57	M	125	DINGO (DAX REPLICA)	1	B	2010	9	0.00	2020	5	7	
600052	1	M	0	1	1	1	1	1	1	0	0	0	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	3	0	1.00	A	125	DAYTONA	1	CU	2010	6	586.94	2010	11	16	
600057	1	M	0	1	1	1	1	1	1	0	0	1	0	0	0	1	1	0	0	1	0	1	1	0	1	0	1	1	0	0	5	0	1.00	A	750	Z 750-N IE 34CV	7	SB	2010	11	2654.29	2010	11	16	
600057	2	M	0	1	1	0	0	0	0	0	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	0	0	2	3	0.85	A	600	GSX-R	6	SS	1997	1	352.23	2014	5	28	
600057	3	M	0	1	1	1	1	1	1	0	1	0	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	3	3	0.64	M	600	BANDIT 34CV	6	BS	1996	6	266.08	2018	5	23	
600062	1	A	0	1	1	1	1	1	1	0	0	1	0	0	0	0	1	0	0	1	0	1	1	0	0	0	0	0	0	0	5	7	0.50	A	0	KYRON	9		2009	9	759.19	2010	11	16	
600062	2	M	0	1	1	1	1	1	1	0	1	1	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	5	4N	0.50	A	1200	SPORTSTER NIGHTSTER 2PLACES	11	B	2012	8	599.27	2012	8	22	
600070	7	C	0	1	1	0	0	0	0	0	0	0	0	0	0	1	0	0	1	0	0	1	1	0	0	0	0	1	0	0	2	0	1.00	S	50	STR SUPERMOTO	0	SM	2013	5	341.87	2018	7	25	
600070	1	M	0	1	1	1	1	1	1	0	0	1	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	5	4N	0.50	A	125	DTR	1	T	2001	10	183.97	2010	11	16	
600070	2	M	0	1	1	1	1	1	1	0	1	0	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	3	4	0.50	A	650	DEAUVILLE	7	GT	1999	12	305.45	2015	1	5	
600070	3	M	0	1	1	1	1	1	1	0	1	1	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	5	4	0.50	A	700	DEAUVILLE ABS	7	GT	2006	1	589.27	2015	4	1	
600070	4	M	0	1	1	1	1	1	1	0	1	1	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	5	5	0.50	A	1100	CB 1100	10	B	2013	7	606.17	2016	5	21	
600070	5	C	0	1	1	0	0	0	0	0	0	0	0	0	0	1	1	0	1	0	0	1	1	0	0	0	0	1	0	0	2	0	1.00	A	50	STR SUPERMOTO	0	SM	2010	1	388.34	2016	7	6	
600070	6	M	0	1	1	0	0	0	0	0	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	0	0	2	5	0.50	A	125	YB-R	1	B	2007	1	252.25	2016	10	6	
600074	1	M	0	1	1	1	1	1	1	0	0	1	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	5	4N	0.52	A	125	VARADERO IE DELUXE	1	TMR	2010	11	292.60	2010	11	18	
600078	1	M	1	1	1	1	1	1	1	0	0	0	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	3	4N	0.50	A	100	SCARABEO	1	SGR	2005	9	149.85	2010	11	16	
600078	4	A	1	1	1	1	1	1	1	0	0	1	0	0	0	0	1	0	0	0	0	1	1	0	0	0	0	0	0	0	5	7	0.50	A	0	ECOSPORT	7		2014	11	0.00	2019	10	7	
600079	1	M	0	1	1	1	1	1	1	0	0	1	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	5	2	0.85	A	125	GRAND DINK	1	SCG	2009	7	679.19	2010	11	16	
600079	2	A	0	1	1	1	1	1	1	0	0	1	0	0	0	0	1	0	0	1	0	1	1	0	0	0	0	0	0	0	5	5	0.72	M	0	206	4		2005	1	735.67	2014	5	30	
600084	3	M	0	1	1	1	1	1	1	0	0	0	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	3	4N	0.50	A	650	F650GS	7	T	2002	2	242.91	2011	4	1	
600091	1	M	0	1	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	1	0	0	0	0	1	0	0	2	6	0.50	A	500	CB	5	B	2001	5	218.89	2010	11	16	
600091	2	M	0	1	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	1	1	0	0	0	0	0	0	0	2	0	1.00	A	250	CRE MTT1	3	EN	2007	12	128.19	2011	3	22	
600091	3	M	0	1	1	0	0	0	0	0	1	0	0	0	0	0	0	0	0	0	0	1	1	0	0	0	0	0	0	0	2	0	1.00	A	300	SE-F R 3.0I	4	EN	2013	1	102.03	2016	1	25	
600095	3	M	0	1	1	1	1	1	1	0	0	1	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	5	4N	0.50	M	1600	TRIKE CHOPPER	14	3R2	2002	3	275.80	2010	12	1	
600095	1	A	0	1	1	1	1	1	1	0	0	0	0	0	0	0	1	0	0	1	0	1	1	0	0	0	0	0	0	0	3	7	0.50	M	0	500	3		1972	8	186.75	2010	11	16	
600095	4	A	0	1	1	0	0	0	0	0	0	0	0	0	0	0	1	0	0	0	0	1	1	0	0	0	0	0	0	0	2	7	0.50	M	0	CLIO	4		2002	10	219.20	2010	12	1	
600095	5	A	0	1	1	1	1	1	1	0	0	0	0	0	0	0	1	0	0	1	0	1	1	0	0	0	0	0	0	0	3	7	0.50	M	0	SPITFIRE	9		1974	6	248.13	2010	11	18	
600095	6	M	0	1	1	1	1	1	1	0	0	0	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	3	4N	0.50	M	125	SR	1	CU	1990	6	116.00	2011	1	14	
600095	7	M	0	1	1	1	1	1	1	0	1	0	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	3	4N	0.50	M	125	SR	1	CU	1990	6	187.24	2016	4	13	
600095	8	M	0	1	1	1	1	1	1	0	1	1	0	0	0	0	0	0	0	1	0	1	1	0	0	0	0	1	0	0	5	4	0.50	M	125	R.RAPTOR	1	CU	2015	3	310.85	2016	5	20	
600096	1	M	0	1	1	1	1	1	1	0	0	1	0	0	0	1	1	0	0	1	0	1	1	0	0	0	0	1	0	0	5	4N	0.50	M	1584	ROAD KING	14	GT	2007	6	726.88	2010	11	13	
600100	1	C	0	1	1	0	0	0	0	0	0	0	0	0	0	1	0	0	0	0	0	1	1	0	0	0	0	0	0	0	2	0	1.00	M	50	LUDIX PRO 1P	0	SGR	2006	3	217.31	2010	11	16	
;
run;

proc sort data=Stat.Clients ;
by nusoc ; 
run; 
proc sort data=Stat.Contrats ;
by nusoc ; 
run;

DATA fusion ;           
 MERGE Stat.Clients (In=A) Stat.Contrats (IN=B);           
 BY nusoc ;
 If A ; 
RUN ;



Data RENAMED;
set fusion (rename=( nusoc=num_client nucon=num_contrat cateco=cat_contrat usagco=usage form=formule BOMACO=Bonus FRACCO=Fractionnement PRMACO=Prime ASAISO=Annee_saisie MSAISO=Mois_saisie JSAISO=Joursaisie ));

Annee = year(date());
run;
/** On crée une variable age du véhicule ainsi que l'age du sociétaire**/
data Base1;
set renamed;
age_vehicule = Annee - acircu ;
age_soc = Annee - anaiso;
run; 
data Base2; 
length bonus_en_tranche $10.;
set Base1; 
If Bonus=0.5 then bonus_en_tranche = '0.5';
Else if  0.5<Bonus<0.75 then bonus_en_tranche = ']0.5-0.75[';
Else if  0.76<Bonus<1 then bonus_en_tranche = ']0.76-1['; 
Else if Bonus = 1 then bonus_en_tranche= '1';
Else bonus_en_tranche='Plus de 1';

run; 
data Base3; 
set Base2; 
If bonus_en_tranche='0.5' then nouvelle_prime= Prime-Prime*(0.1);
Else If  bonus_en_tranche=']0.5-0.75[' then nouvelle_prime= Prime-Prime*(0.05);
Else If bonus_en_tranche in (']0.76-1[' '1' ) then nouvelle_prime= Prime;
Else If bonus_en_tranche='Plus de 1' then nouvelle_prime=Prime+32; 
run;
/** Ici, on renomme sitpav, qualso et sexe **/
data Base4; 
length sitpav $50.;
length qualso $50.;
length sexe $50.;
set Base3; 
If sitpav in ('I' 'M' 'S') then Magazine = 'Abonné';
Else if  sitpav in ('R' 'N') then Magazine = 'Non Abonné';
If qualso in ('C' 'F' 'G', 'H') then Qualite = 'Partenaire';
Else if  qualso ='N' then Qualite = 'Non Partenaire';
If sexsoc='1' then sexe='Homme';
Else if sexsoc='2' then sexe='Femme';
Else if sexsoc='3' then sexe='Personne morale'; 
run; 

data Base5;
 set Base4;
 rename aefdco= a_effet_contrat;
 rename mefdco= mois_effet_contrat;
 rename jefdco= j_effet_contrat ;
 rename idpaco= partenariat;
 rename cdepso= departement;
 rename cvilso= ville;
 rename sexsoc= sexe;
 rename  bgesso= bureau_R;
 rename aadhso= an_adhesion;
 rename anaiso= an_naissance;
 rename mnaiso= moi_naissance;
 rename jnaiso= j_naissance;
 rename cspsoc= c_socio_pro;
 rename consoc= list_contrat;
 rename qualso= qualite;
 rename sitpav= A_magazine;
  rename asaiso= an_s_client;
  rename msaiso= moi_s_client;
  rename jsaiso= j_s_client;
  rename sitmat= s_matrimonial;
  rename nbenf= nb_enfants;
  rename accmai= par_mail;
  rename accsms= par_sms; 
rename  g01co = respons_civile;
  rename g02co= defense_recours;
  rename g03co= vol ;
  rename g04co= Incendie ;
  rename  g05co = cata_naturelle ;
  rename  g06co = Bris_de_glace;
  rename  g09co = Dommage_tt_accid;
rename  g10co = outil_travail;
rename  g13co = corp_1;
rename  g15co = corp_3 ;
rename  g16co = corp_scolaire;
rename  g17co = cata_techno;
rename  g18co = objets_transportes;
rename  g19co = assist_vehicule;
rename  g21co = assist_perso;
rename  g22co = rc_hors_circul;
rename  g23co = accessoires_vol;
rename  g25co = accessoires_dommage;
rename  g26co = equipement;
rename  g28co = moto_transportee;
run ; 
/** Ici, on supprime les variables qui ne nous intéressent pas ainsi que les variables que nous avons renomés **/
data Base_finale; 
set Base5; 
drop g07co g08co g11co g12co g24co g14co g27co mnaiso jnaiso sitpav qualso sexsoc idpaco mcircu partenariat  ; 
run; 

/**'Distribution de la nouvelle prime en fonctin du genre ' **/
title 'Distribution de la nouvelle prime en fonctin du genre ';
ods graphics on;
proc univariate data=Base_finale noprint;
class sexe;
   histogram   nouvelle_prime/ odstitle = title NORMAL;
   inset n = 'Densité ' / position=ne;
   label sexe='Genre';
run;


/** Distribution de la nouvelle prime en fonction du contrat **/
title 'Distribution de la nouvelle prime en fonction du contrat ';
ods graphics on;
proc univariate data=Base_finale noprint;
class cat_contrat;
   histogram   nouvelle_prime/ odstitle = title NORMAL;
   inset n = 'Densité ' / position=ne;
   label sexe='Genre';
run;


proc means Data=Base_finale order=freq; ods graphics on;
Var respons_civile	defense_recours	vol	Incendie	cata_naturelle	Bris_de_glace	Dommage_tt_accid	outil_travail	corp_1	corp_3	corp_scolaire	cata_techno	objets_transportes	assist_vehicule	assist_perso	rc_hors_circul	accessoires_vol	accessoires_dommage	equipement	moto_transportee
  ;

run;
