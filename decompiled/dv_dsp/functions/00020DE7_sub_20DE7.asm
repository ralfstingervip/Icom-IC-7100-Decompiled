; ============================================================================
; Function: sub_20DE7
; Address:  0x00020DE7 - 0x00020E07 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0x00029984 (sub_298B1) [Code_Near_Call]
; ============================================================================

sub_20DE7:
  ; XREF IN: 0x00029984(Code_Near_Call)
  00020DE7  F20D000C0022      band    *AR0(#22h), #0Ch, TC1
  00020DED  3C04              mov     #0, T0
  00020DEF  9EF4              xccpart !TC1
  00020DF1  047411            bcc     locret_20E05, !TC1  ; XREF OUT: 0x00020E05:locret_20E05
  00020DF4  EC31BE0FA000      amar    *(#0FA000h), XAR3  ; XREF OUT: 0x001F4000
  00020DFA  90B0              mov     XAR3, AC0
  00020DFC  EB0D080020        mov     AC0, dbl(*AR0(#20h))
  00020E01  76040048          mov     #400h, T0
locret_20E05:
  ; XREF IN: 0x00020DF1(Code_Near_Jump)
  00020E05  4804              ret
