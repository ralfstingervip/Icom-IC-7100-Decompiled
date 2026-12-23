; ============================================================================
; Function: sub_FFF031A2
; Address:  0xFFF031A2 - 0xFFF031AC (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF39864 (sub_FFF39841) [Code_Near_Call]
;   <- 0xFFF40704 (sub_FFF406EF) [Code_Near_Call]
; ============================================================================

sub_FFF031A2:
  ; XREF IN: 0xFFF39864(Code_Near_Call), 0xFFF40704(Code_Near_Call)
  FFF031A2  FB42F0880000      mov.l   #byte_88F0, r4  ; XREF OUT: 0x000088F0:byte_88F0
  FFF031A8  F84400            mov.b   #0, [r4]
  FFF031AB  02                rts
