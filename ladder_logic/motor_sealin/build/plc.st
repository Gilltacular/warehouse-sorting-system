TYPE
  LOGLEVEL : (CRITICAL, WARNING, INFO, DEBUG) := INFO;
END_TYPE

FUNCTION_BLOCK LOGGER
  VAR_INPUT
    TRIG : BOOL;
    MSG : STRING;
    LEVEL : LOGLEVEL := INFO;
  END_VAR
  VAR
    TRIG0 : BOOL;
  END_VAR

  IF TRIG AND NOT TRIG0 THEN
  {{
   LogMessage(GetFbVar(LEVEL),(char*)GetFbVar(MSG, .body),GetFbVar(MSG, .len));
  }}
  END_IF;
  TRIG0:=TRIG;
END_FUNCTION_BLOCK


PROGRAM Main
  VAR_EXTERNAL
    StartButton : BOOL;
    StopButton : BOOL;
    ShiftComplete : BOOL;
    PhotoEye : BOOL;
    PhotoStable : BOOL;
    MasterMotor : BOOL;
    CountPreset : INT;
  END_VAR
  VAR
    R_TRIG1 : R_TRIG;
  END_VAR

  MasterMotor := ShiftComplete AND NOT(StopButton) AND (MasterMotor OR StartButton);
  DebounceTimer(IN := PhotoEye, PT := T#50ms);
  PhotoStable := DebounceTimer.Q;
  R_TRIG1(CLK := PhotoStable);
  PackageCounter(CU := R_TRIG1.Q, R := ShiftComplete, PV := CountPreset);
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    VAR_GLOBAL
      StartButton : BOOL;
      StopButton : BOOL;
      ShiftComplete : BOOL;
      PhotoEye : BOOL;
      PhotoStable : BOOL;
      MasterMotor : BOOL;
      CountPreset : INT := 50;
    END_VAR
    TASK task0(INTERVAL := T#20ms,PRIORITY := 0);
    PROGRAM instance0 WITH task0 : Main;
  END_RESOURCE
END_CONFIGURATION
