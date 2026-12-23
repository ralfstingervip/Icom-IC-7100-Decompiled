; ============================================================================
; Function: sub_FFF53630
; Address:  0xFFF53630 - 0xFFF5363A (size=10 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3C08D (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF538DA (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF53916 (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF5391B (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF53928 (sub_FFF537EE) [Code_Near_Call]
; ============================================================================

sub_FFF53630:
  ; XREF IN: 0xFFF3C08D(Code_Near_Call), 0xFFF538DA(Code_Near_Call), 0xFFF53916(Code_Near_Call), 0xFFF5391B(Code_Near_Call), 0xFFF53928(Code_Near_Call)
  FFF53630  FB42E5F10000      mov.l   #byte_F1E5, r4  ; XREF OUT: 0x0000F1E5:byte_F1E5
  FFF53636  F84400            mov.b   #0, [r4]
  FFF53639  02                rts
