PROGRAM Main
  VAR_EXTERNAL
    StartButton : BOOL;
    StopButton : BOOL;
    ShiftComplete : BOOL;
    PhotoEye : BOOL;
    PhotoStable : BOOL;
    MasterMotor : BOOL;
    DebounceTimer : TON;
    PackageCounter : CTU;
    CountPreset : INT;
  END_VAR

  MasterMotor := ShiftComplete AND NOT(StopButton) AND (MasterMotor OR StartButton);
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
      DebounceTimer : TON;
      PackageCounter : CTU;
      CountPreset : INT := 50;
    END_VAR
    TASK task0(INTERVAL := T#20ms,PRIORITY := 0);
    PROGRAM instance0 WITH task0 : Main;
  END_RESOURCE
END_CONFIGURATION
