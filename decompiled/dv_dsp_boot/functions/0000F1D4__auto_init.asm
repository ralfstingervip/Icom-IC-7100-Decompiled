; ============================================================================
; Function: _auto_init
; Address:  0x0000F1D4 - 0x0000F207 (size=76 bytes, chunks=2)
; Callers (1):
;   <- 0x0000F2D0 (_c_int00) [Code_Near_Call]
; ============================================================================

; --- Chunk 0x0000F1D4..0x0000F207 ---
_auto_init:
  ; XREF IN: 0x0000F2D0(Code_Near_Call)
  0000F1D4  4EFF              aadd    #-1, SP
  0000F1D6  EC318E0079AC      amar    *(#_cinit_table), XAR0  ; XREF OUT: 0x0000F358:_cinit_table
  0000F1DC  368F              not     AR0, AR7
  0000F1DE  040F29            bcc     loc_F20A, AR7 == #0  ; XREF OUT: 0x0000F20A:loc_F20A
loc_F1E1:
  ; XREF IN: 0x0000F200(Code_Near_Jump), 0x0000F208(Code_Near_Jump)
  0000F1E1  AA03              mov     *AR0+, AR2
  0000F1E3  040A24            bcc     loc_F20A, AR2 == #0  ; XREF OUT: 0x0000F20A:loc_F20A
  0000F1E6  F9038808          mov     uns(*AR0+) << #8, AC0
  0000F1EA  431A              || sub #1, AR2
  0000F1EC  DF0315            mov     uns(*AR0+), AC1
  0000F1EF  53AC              || mov AR2, CSR
  0000F1F1  101138            or      AC1 >> #8, AC0
  0000F1F4  18FF11            and     #0FFh, AC1, AC1
  0000F1F7  900E              mov     AC0, XAR6
  0000F1F9  6391              bcc     loc_F202, AC1 != #0  ; XREF OUT: 0x0000F202:loc_F202
  0000F1FB  4800              rpt     CSR
  0000F1FD  800714            mov     *AR0+, *AR6+
  0000F200  4A5F              b       loc_F1E1  ; XREF OUT: 0x0000F1E1:loc_F1E1
loc_F202:
  ; XREF IN: 0x0000F1F9(Code_Near_Jump)
  0000F202  4800              rpt     CSR
  0000F204  800714            mov     *AR0+, *AR6+
; --- Chunk 0x0000F208..0x0000F221 ---
  0000F208  4A57              b       loc_F1E1  ; XREF OUT: 0x0000F1E1:loc_F1E1
loc_F20A:
  ; XREF IN: 0x0000F1DE(Code_Near_Jump), 0x0000F1E3(Code_Near_Jump)
  0000F20A  EC31EE7FFFFF      amar    *(#7FFFFFh), XAR6  ; XREF OUT: 0x00FFFFFE
  0000F210  36EF              not     AR6, AR7
  0000F212  648F              bcc     loc_F21D, AR7 == #0  ; XREF OUT: 0x0000F21D:loc_F21D
loc_F214:
  ; XREF IN: 0x0000F21B(Code_Near_Jump)
  0000F214  EDC308            mov     dbl(*AR6+), AC0
  0000F217  6200              bcc     loc_F21D, AC0 == #0  ; XREF OUT: 0x0000F21D:loc_F21D
  0000F219  9200              call    AC0
  0000F21B  4A77              b       loc_F214  ; XREF OUT: 0x0000F214:loc_F214
loc_F21D:
  ; XREF IN: 0x0000F212(Code_Near_Jump), 0x0000F217(Code_Near_Jump)
  0000F21D  4E01              aadd    #1, SP
  0000F21F  4804              ret
