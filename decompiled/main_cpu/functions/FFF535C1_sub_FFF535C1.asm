; ============================================================================
; Function: sub_FFF535C1
; Address:  0xFFF535C1 - 0xFFF535CF (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBA6 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5ACEE (sub_FFF5ACEE) [Code_Near_Call]
; ============================================================================

sub_FFF535C1:
  ; XREF IN: 0xFFF1BBA6(Code_Near_Call)
  FFF535C1  052D7700          bsr.a   sub_FFF5ACEE  ; XREF OUT: 0xFFF5ACEE:sub_FFF5ACEE
  FFF535C5  FB42E5F10000      mov.l   #byte_F1E5, r4  ; XREF OUT: 0x0000F1E5:byte_F1E5
  FFF535CB  F84400            mov.b   #0, [r4]
  FFF535CE  02                rts
