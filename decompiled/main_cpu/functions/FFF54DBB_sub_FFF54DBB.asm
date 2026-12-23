; ============================================================================
; Function: sub_FFF54DBB
; Address:  0xFFF54DBB - 0xFFF54DC9 (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF30C29 (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF31388 (sub_FFF312EB) [Code_Near_Call]
; ============================================================================

sub_FFF54DBB:
  ; XREF IN: 0xFFF30C29(Code_Near_Call), 0xFFF31388(Code_Near_Call)
  FFF54DBB  5B11              movu.b  r1, r1
  FFF54DBD  FB528C0F0000      mov.l   #byte_F8C, r5  ; XREF OUT: 0x00000F8C:byte_F8C
  FFF54DC3  6C31              shll    #3, r1
  FFF54DC5  FEC151            movu.b  [r1, r5], r1
  FFF54DC8  02                rts
