; ============================================================================
; Function: sub_FFF5149F
; Address:  0xFFF5149F - 0xFFF514A8 (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2B6DF (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B93A (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF3B6DF (sub_FFF3B6A6) [Code_Near_Call]
; ============================================================================

sub_FFF5149F:
  ; XREF IN: 0xFFF2B6DF(Code_Near_Call), 0xFFF2B93A(Code_Near_Call), 0xFFF3B6DF(Code_Near_Call)
  FFF5149F  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF514A5  B9C9              movu.w  0Eh[r4], r1
  FFF514A7  02                rts
