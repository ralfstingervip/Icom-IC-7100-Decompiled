; ============================================================================
; Function: sub_14605
; Address:  0x00014605 - 0x00014615 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0x00013AC4 (sub_13A84) [Code_Near_Call]
; ============================================================================

sub_14605:
  ; XREF IN: 0x00013AC4(Code_Near_Call)
  00014605  EC31BE017700      amar    *(#word_2EE00), XAR3  ; XREF OUT: 0x0002EE00:word_2EE00
  0001460B  90B0              mov     XAR3, AC0
  0001460D  EB3108001922      mov     AC0, dbl(*(#dword_3244))  ; XREF OUT: 0x00003244:dword_3244
  00014613  4804              ret
