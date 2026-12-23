; ============================================================================
; Function: sub_FFF4F482
; Address:  0xFFF4F482 - 0xFFF4F491 (size=15 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4650E (sub_FFF46159) [Code_Near_Call]
;   <- 0xFFF46534 (sub_FFF46159) [Code_Near_Call]
;   <- 0xFFF499FF (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF4F482:
  ; XREF IN: 0xFFF4650E(Code_Near_Call), 0xFFF46534(Code_Near_Call), 0xFFF499FF(Code_Near_Call)
  FFF4F482  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4F488  594595            movu.b  95h[r4], r5
  FFF4F48B  6125              cmp     #2, r5
  FFF4F48D  FCDB10            sceq.l  r1
  FFF4F490  02                rts
