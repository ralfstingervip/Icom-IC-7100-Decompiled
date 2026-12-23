; ============================================================================
; Function: sub_FFF24ED5
; Address:  0xFFF24ED5 - 0xFFF24EDF (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BB92 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF24ED5:
  ; XREF IN: 0xFFF1BB92(Code_Near_Call)
  FFF24ED5  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF24EDB  F84400            mov.b   #0, [r4]
  FFF24EDE  02                rts
