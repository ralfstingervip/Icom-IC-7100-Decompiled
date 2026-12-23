; ============================================================================
; Function: sub_FFF4DE11
; Address:  0xFFF4DE11 - 0xFFF4DE1B (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF25C6A (sub_FFF25C17) [Code_Near_Call]
;   <- 0xFFF43BFB (sub_FFF43BC7) [Code_Near_Call]
; ============================================================================

sub_FFF4DE11:
  ; XREF IN: 0xFFF25C6A(Code_Near_Call), 0xFFF43BFB(Code_Near_Call)
  FFF4DE11  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4DE17  594191            movu.b  91h[r4], r1
  FFF4DE1A  02                rts
