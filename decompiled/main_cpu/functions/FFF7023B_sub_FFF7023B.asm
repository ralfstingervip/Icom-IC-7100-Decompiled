; ============================================================================
; Function: sub_FFF7023B
; Address:  0xFFF7023B - 0xFFF70245 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D871 (sub_FFF0D83B) [Code_Near_Call]
; ============================================================================

sub_FFF7023B:
  ; XREF IN: 0xFFF0D871(Code_Near_Call)
  FFF7023B  FB42A32B0100      mov.l   #byte_12BA3, r4  ; XREF OUT: 0x00012BA3:byte_12BA3
  FFF70241  F84401            mov.b   #1, [r4]
  FFF70244  02                rts
