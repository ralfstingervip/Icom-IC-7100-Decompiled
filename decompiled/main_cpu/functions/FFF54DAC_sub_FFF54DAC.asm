; ============================================================================
; Function: sub_FFF54DAC
; Address:  0xFFF54DAC - 0xFFF54DBB (size=15 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF30C21 (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF31356 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF31380 (sub_FFF312EB) [Code_Near_Call]
; ============================================================================

sub_FFF54DAC:
  ; XREF IN: 0xFFF30C21(Code_Near_Call), 0xFFF31356(Code_Near_Call), 0xFFF31380(Code_Near_Call)
  FFF54DAC  5B11              movu.b  r1, r1
  FFF54DAE  FB52880F0000      mov.l   #byte_F88, r5  ; XREF OUT: 0x00000F88:byte_F88
  FFF54DB4  6C31              shll    #3, r1
  FFF54DB6  4B15              add     r1, r5
  FFF54DB8  EC51              mov.l   [r5], r1
  FFF54DBA  02                rts
