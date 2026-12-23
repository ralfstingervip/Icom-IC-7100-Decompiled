; ============================================================================
; Function: sub_29D0C
; Address:  0x00029D0C - 0x00029D3B (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0x00022DEB (sub_22BEB) [Code_Near_Call]
; Callees (2):
;   -> 0x00029BCB (sub_29BCB) [Code_Near_Call]
;   -> 0x000277FA (sub_277FA) [Code_Near_Call]
; ============================================================================

sub_29D0C:
  ; XREF IN: 0x00022DEB(Code_Near_Call)
  00029D0C  50D5              pshboth XAR5
  00029D0E  EC21DE            amar    *AR1, XAR5
  00029D11  4EC8              aadd    #-38h, SP
  00029D13  ECA1CE            amar    *AR5, XAR4
  00029D16  A553              mov     *AR2(short(#1)), T1
  00029D18  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00029D1B  8AB5              mov     *AR5(short(#2)), T0
  00029D1D  C41C08            || aadd #8, AR4
  00029D20  EC81AE            amar    *AR4, XAR2
  00029D23  08FEA5            call    sub_29BCB  ; XREF OUT: 0x00029BCB:sub_29BCB
  00029D26  ECA18E            amar    *AR5, XAR0
  00029D29  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00029D2C  8AB5              mov     *AR5(short(#2)), T0
  00029D2E  841C08            || aadd #8, AR0
  00029D31  6C0277FA          call    sub_277FA  ; XREF OUT: 0x000277FA:sub_277FA
  00029D35  4E38              aadd    #38h, SP
  00029D37  50D4              popboth XAR5
  00029D39  4804              ret
