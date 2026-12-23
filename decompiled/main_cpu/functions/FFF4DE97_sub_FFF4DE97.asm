; ============================================================================
; Function: sub_FFF4DE97
; Address:  0xFFF4DE97 - 0xFFF4DEA1 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF440AA (sub_FFF43FC3) [Code_Near_Call]
;   <- 0xFFF4EA2F (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF4DE97:
  ; XREF IN: 0xFFF440AA(Code_Near_Call), 0xFFF4EA2F(Code_Near_Call)
  FFF4DE97  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4DE9D  594189            movu.b  89h[r4], r1
  FFF4DEA0  02                rts
