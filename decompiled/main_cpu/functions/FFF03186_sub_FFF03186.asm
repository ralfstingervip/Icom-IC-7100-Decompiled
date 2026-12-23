; ============================================================================
; Function: sub_FFF03186
; Address:  0xFFF03186 - 0xFFF03190 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD4F (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF03186:
  ; XREF IN: 0xFFF1BD4F(Code_Near_Call)
  FFF03186  FB42F0880000      mov.l   #byte_88F0, r4  ; XREF OUT: 0x000088F0:byte_88F0
  FFF0318C  F84400            mov.b   #0, [r4]
  FFF0318F  02                rts
