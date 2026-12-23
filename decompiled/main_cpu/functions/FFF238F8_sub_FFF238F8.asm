; ============================================================================
; Function: sub_FFF238F8
; Address:  0xFFF238F8 - 0xFFF23913 (size=27 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF0BDAD (sub_FFF0BDAD) [Code_Near_Call]
;   <- 0xFFF21A8A (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF23881 (sub_FFF23881) [Code_Near_Call]
;   <- 0xFFF238D1 (sub_FFF238A3) [Code_Near_Jump]
;   <- 0xFFF28FFB (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF3C22F (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF41B42 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41BFE (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF42715 (sub_FFF42629) [Code_Near_Call]
;   <- 0xFFF43628 (sub_FFF4361A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF238F8:
  ; XREF IN: 0xFFF0BDAD(Code_Near_Call), 0xFFF21A8A(Code_Near_Call), 0xFFF23881(Code_Near_Call), 0xFFF238D1(Code_Near_Jump), 0xFFF28FFB(Code_Near_Call), 0xFFF3C22F(Code_Near_Call), 0xFFF41B42(Code_Near_Call), 0xFFF41BFE(Code_Near_Call), ... (+2)
  FFF238F8  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF238FE  F456              btst    #6, [r5].b
  FFF23900  2012              beq.b   loc_FFF23912  ; XREF OUT: 0xFFF23912:loc_FFF23912
  FFF23902  F05E              bclr    #6, [r5].b
  FFF23904  F05B              bclr    #3, [r5].b
  FFF23906  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2390C  F054              bset    #4, [r5].b
  FFF2390E  04D7BAFE          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF23912:
  ; XREF IN: 0xFFF23900(Code_Near_Jump)
  FFF23912  02                rts
