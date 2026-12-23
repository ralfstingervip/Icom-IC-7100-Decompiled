; ============================================================================
; Function: sub_FFF4DE1B
; Address:  0xFFF4DE1B - 0xFFF4DE25 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF25C57 (sub_FFF25C17) [Code_Near_Call]
;   <- 0xFFF43C04 (sub_FFF43BC7) [Code_Near_Call]
; ============================================================================

sub_FFF4DE1B:
  ; XREF IN: 0xFFF25C57(Code_Near_Call), 0xFFF43C04(Code_Near_Call)
  FFF4DE1B  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4DE21  594192            movu.b  92h[r4], r1
  FFF4DE24  02                rts
