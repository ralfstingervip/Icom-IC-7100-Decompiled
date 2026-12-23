; ============================================================================
; Function: sub_FFF5146C
; Address:  0xFFF5146C - 0xFFF51475 (size=9 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF31823 (sub_FFF31820) [Code_Near_Call]
;   <- 0xFFF34227 (sub_FFF341FC) [Code_Near_Call]
;   <- 0xFFF3B53E (sub_FFF3B52D) [Code_Near_Call]
;   <- 0xFFF3B732 (sub_FFF3B71C) [Code_Near_Call]
;   <- 0xFFF3B7E7 (sub_FFF3B7D1) [Code_Near_Call]
;   <- 0xFFF3B8D4 (sub_FFF3B8C3) [Code_Near_Call]
;   <- 0xFFF4CC1F (sub_FFF4CBF0) [Code_Near_Call]
; ============================================================================

sub_FFF5146C:
  ; XREF IN: 0xFFF31823(Code_Near_Call), 0xFFF34227(Code_Near_Call), 0xFFF3B53E(Code_Near_Call), 0xFFF3B732(Code_Near_Call), 0xFFF3B7E7(Code_Near_Call), 0xFFF3B8D4(Code_Near_Call), 0xFFF4CC1F(Code_Near_Call)
  FFF5146C  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51472  5841              movu.b  [r4], r1
  FFF51474  02                rts
