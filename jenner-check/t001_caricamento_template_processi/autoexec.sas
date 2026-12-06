options obs=100; /* cap input rows for the captured run */

/* stand-ins for the Excel workbook sheets and the ODBC target tables */
libname temp ".";
libname ORCH ".";

data temp.contesti; length Contesto $32; Contesto="CTX1"; output; Contesto="CTX2"; output; run;
data temp.catene; length Contesto Catena Fase Processo Verifica Consistenza Esclusivo $32;
  Contesto="CTX1"; Catena="CAT1"; Fase="F1"; Processo="P1"; Verifica="x"; Consistenza="s"; Esclusivo=""; output;
  Contesto="CTX1"; Catena="CAT1"; Fase="F2"; Processo="P2"; Verifica=""; Consistenza="X"; Esclusivo="S"; output;
  Contesto="CTX2"; Catena="CAT2"; Fase="F1"; Processo="P1"; Verifica="S"; Consistenza=""; Esclusivo="x"; output; run;
data temp.processi; length Contesto Processo Nome Shell $64; Peso=1;
  Contesto="CTX1"; Processo="P1"; Nome="Carica dati"; Shell="load.sh"; output;
  Contesto="CTX1"; Processo="P2"; Nome="Calcola"; Shell="calc.sh"; Peso=2; output; run;
data temp.input; length Contesto Catena Fase Processo Input Tipo $64;
  Contesto="CTX1"; Catena="CAT1"; Fase="F1"; Processo="P1"; Input="in_a"; Tipo="T"; output; run;
data temp.output; length Contesto Catena Fase Processo Output Tipo $64;
  Contesto="CTX1"; Catena="CAT1"; Fase="F1"; Processo="P1"; Output="out_a"; Tipo="T"; output; run;
data temp.parametri; length Contesto Set Run Scenario Chiave label Tipo Dominio Valore Business $64;
  Contesto="CTX1"; Set="S1"; Run="Gest1"; Scenario="Tutti"; Chiave="K1"; label="Param 1"; Tipo="N"; Dominio="0,2"; Valore="1"; Business="P"; output;
  Contesto="CTX1"; Set="S1"; Run="Gest1"; Scenario="Base"; Chiave="K2"; label="Param 2"; Tipo="N"; Dominio="1,3"; Valore="2"; Business="U"; output; run;
data temp.profili; length Contesto Profilo Ruolo $64;
  Contesto="CTX1"; Profilo="Admin"; Ruolo="R1"; output; run;
data temp.scenari; length Contesto Scenario $64;
  Contesto="CTX1"; Scenario="Base"; output; run;

/* empty target tables with the same shape the script inserts */
data ORCH.ORCH_CONTESTI; length c_Contesto $32; stop; run;
data ORCH.ORCH_CATENE; length c_Contesto c_Catena c_Fase c_Processo $32 f_PntVerifica f_PntConsistenza f_Esclusivo $1; stop; run;
data ORCH.ORCH_PROCESSI; length c_Contesto c_Processo $32 x_Processo x_Shell $256 n_Peso 8; stop; run;
data ORCH.ORCH_INPUT; length c_Contesto c_Catena c_Fase c_Processo $32 x_Input $256 c_TipoInput $32; stop; run;
data ORCH.ORCH_OUTPUT; length c_Contesto c_Catena c_Fase c_Processo $32 x_Output $256 c_TipoOutput $32; stop; run;
data ORCH.ORCH_PARAMETRI; length c_Contesto c_SetParametri c_Run c_Scenario c_Chiave $32 x_Chiave $80 c_Type $32 c_Dominio $256 x_Valore $256 f_Business $1; stop; run;
data ORCH.ORCH_PROFILI; length c_Contesto c_Profilo c_Ruolo $32; stop; run;
data ORCH.ORCH_SCENARI; length c_Contesto c_Scenario $32 n_Ordine 8; stop; run;
