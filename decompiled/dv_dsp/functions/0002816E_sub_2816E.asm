; ============================================================================
; Function: sub_2816E
; Address:  0x0002816E - 0x0002818E (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0x000282B4 (sub_282AA) [Code_Near_Call]
; ============================================================================

sub_2816E:
  ; XREF IN: 0x000282B4(Code_Near_Call)
  0002816E  3C00              mov     #0, AC0
  00028170  043412            bcc     loc_28185, T0 <= #0  ; XREF OUT: 0x00028185:loc_28185
  00028173  7C000194          sub     #1, T0, AR1
  00028177  529E              mov     AR1, BRC0
  00028179  ED0318            mov     dbl(*AR0+), AC1
  0002817C  4A82              rptblocal loc_28180  ; XREF OUT: 0x00028180:loc_28180
  0002817E  3211              abs     AC1
loc_28180:
  ; XREF IN: 0x0002817C(Data_Informational)
  00028180  ED0318            mov     dbl(*AR0+), AC1
  00028183  2F10              || max AC1, AC0
loc_28185:
  ; XREF IN: 0x00028170(Code_Near_Jump)
  00028185  100900            mant    AC0, AC0
  00028188  3C04              mov     #0, T0
  0002818A  9E80              xccpart AC0 == #0
  0002818C  4804              ret
