; ============================================================================
; Function: _auto_init
; Address:  0x00019883 - 0x000198B6 (size=76 bytes, chunks=2)
; Callers (1):
;   <- 0x00019A42 (_c_int00) [Code_Near_Call]
; ============================================================================

; --- Chunk 0x00019883..0x000198B6 ---
_auto_init:
  ; XREF IN: 0x00019A42(Code_Near_Call)
  00019883  4EFF              aadd    #-1, SP
  00019885  EC318E00CD40      amar    *(#_cinit_table), XAR0  ; XREF OUT: 0x00019A80:_cinit_table
  0001988B  368F              not     AR0, AR7
  0001988D  040F29            bcc     loc_198B9, AR7 == #0  ; XREF OUT: 0x000198B9:loc_198B9
loc_19890:
  ; XREF IN: 0x000198AF(Code_Near_Jump), 0x000198B7(Code_Near_Jump)
  00019890  AA03              mov     *AR0+, AR2
  00019892  040A24            bcc     loc_198B9, AR2 == #0  ; XREF OUT: 0x000198B9:loc_198B9
  00019895  F9038808          mov     uns(*AR0+) << #8, AC0
  00019899  431A              || sub #1, AR2
  0001989B  DF0315            mov     uns(*AR0+), AC1
  0001989E  53AC              || mov AR2, CSR
  000198A0  101138            or      AC1 >> #8, AC0
  000198A3  18FF11            and     #0FFh, AC1, AC1
  000198A6  900E              mov     AC0, XAR6
  000198A8  6391              bcc     loc_198B1, AC1 != #0  ; XREF OUT: 0x000198B1:loc_198B1
  000198AA  4800              rpt     CSR
  000198AC  800714            mov     *AR0+, *AR6+
  000198AF  4A5F              b       loc_19890  ; XREF OUT: 0x00019890:loc_19890
loc_198B1:
  ; XREF IN: 0x000198A8(Code_Near_Jump)
  000198B1  4800              rpt     CSR
  000198B3  800714            mov     *AR0+, *AR6+
; --- Chunk 0x000198B7..0x000198D0 ---
  000198B7  4A57              b       loc_19890  ; XREF OUT: 0x00019890:loc_19890
loc_198B9:
  ; XREF IN: 0x0001988D(Code_Near_Jump), 0x00019892(Code_Near_Jump)
  000198B9  EC31EE7FFFFF      amar    *(#7FFFFFh), XAR6  ; XREF OUT: 0x00FFFFFE
  000198BF  36EF              not     AR6, AR7
  000198C1  648F              bcc     loc_198CC, AR7 == #0  ; XREF OUT: 0x000198CC:loc_198CC
loc_198C3:
  ; XREF IN: 0x000198CA(Code_Near_Jump)
  000198C3  EDC308            mov     dbl(*AR6+), AC0
  000198C6  6200              bcc     loc_198CC, AC0 == #0  ; XREF OUT: 0x000198CC:loc_198CC
  000198C8  9200              call    AC0
  000198CA  4A77              b       loc_198C3  ; XREF OUT: 0x000198C3:loc_198C3
loc_198CC:
  ; XREF IN: 0x000198C1(Code_Near_Jump), 0x000198C6(Code_Near_Jump)
  000198CC  4E01              aadd    #1, SP
  000198CE  4804              ret
