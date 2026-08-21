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
