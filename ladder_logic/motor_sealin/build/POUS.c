void LOGGER_init__(LOGGER *data__, BOOL retain) {
  __INIT_VAR(data__->EN,__BOOL_LITERAL(TRUE),retain)
  __INIT_VAR(data__->ENO,__BOOL_LITERAL(TRUE),retain)
  __INIT_VAR(data__->TRIG,__BOOL_LITERAL(FALSE),retain)
  __INIT_VAR(data__->MSG,__STRING_LITERAL(0,""),retain)
  __INIT_VAR(data__->LEVEL,LOGLEVEL__INFO,retain)
  __INIT_VAR(data__->TRIG0,__BOOL_LITERAL(FALSE),retain)
}

// Code part
void LOGGER_body__(LOGGER *data__) {
  // Control execution
  if (!__GET_VAR(data__->EN)) {
    __SET_VAR(data__->,ENO,,__BOOL_LITERAL(FALSE));
    return;
  }
  else {
    __SET_VAR(data__->,ENO,,__BOOL_LITERAL(TRUE));
  }
  // Initialise TEMP variables

  if ((__GET_VAR(data__->TRIG,) && !(__GET_VAR(data__->TRIG0,)))) {
    #define GetFbVar(var,...) __GET_VAR(data__->var,__VA_ARGS__)
    #define SetFbVar(var,val,...) __SET_VAR(data__->,var,__VA_ARGS__,val)

   LogMessage(GetFbVar(LEVEL),(char*)GetFbVar(MSG, .body),GetFbVar(MSG, .len));
  
    #undef GetFbVar
    #undef SetFbVar
;
  };
  __SET_VAR(data__->,TRIG0,,__GET_VAR(data__->TRIG,));

  goto __end;

__end:
  return;
} // LOGGER_body__() 





void MAIN_init__(MAIN *data__, BOOL retain) {
  __INIT_EXTERNAL(BOOL,STARTBUTTON,data__->STARTBUTTON,retain)
  __INIT_EXTERNAL(BOOL,STOPBUTTON,data__->STOPBUTTON,retain)
  __INIT_EXTERNAL(BOOL,SHIFTCOMPLETE,data__->SHIFTCOMPLETE,retain)
  __INIT_EXTERNAL(BOOL,PHOTOEYE,data__->PHOTOEYE,retain)
  __INIT_EXTERNAL(BOOL,PHOTOSTABLE,data__->PHOTOSTABLE,retain)
  __INIT_EXTERNAL(BOOL,MASTERMOTOR,data__->MASTERMOTOR,retain)
  __INIT_EXTERNAL_FB(TON,DEBOUNCETIMER,data__->DEBOUNCETIMER,retain)
  __INIT_EXTERNAL_FB(CTU,PACKAGECOUNTER,data__->PACKAGECOUNTER,retain)
  __INIT_EXTERNAL(INT,COUNTPRESET,data__->COUNTPRESET,retain)
}

// Code part
void MAIN_body__(MAIN *data__) {
  // Initialise TEMP variables

  __SET_EXTERNAL(data__->,MASTERMOTOR,,((__GET_EXTERNAL(data__->SHIFTCOMPLETE,) && !(__GET_EXTERNAL(data__->STOPBUTTON,))) && (__GET_EXTERNAL(data__->MASTERMOTOR,) || __GET_EXTERNAL(data__->STARTBUTTON,))));

  goto __end;

__end:
  return;
} // MAIN_body__() 





