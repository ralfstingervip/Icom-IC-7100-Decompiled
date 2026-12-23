; ============================================================================
; Function: sub_24734
; Address:  0x00024734 - 0x00024778 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0x00024860 (sub_24804) [Code_Near_Call]
; Callees (1):
;   -> 0x000241A1 (sub_241A1) [Code_Near_Call]
; ============================================================================

sub_24734:
  ; XREF IN: 0x00024860(Code_Near_Call)
  00024734  50D5              pshboth XAR5
  00024736  76E20098          mov     #-1E00h, AR1
  0002473A  EC01DE            amar    *AR0, XAR5
  0002473D  AAAD0028          mov     *AR5(#28h), AR2
  00024741  1294A0            cmp     AR1 < AR2, TC1
  00024744  046427            bcc     loc_2476E, TC1  ; XREF OUT: 0x0002476E:loc_2476E
  00024747  A4AD0029          mov     *AR5(#29h), T0
  0002474B  A5AD0039          mov     *AR5(#39h), T1
  0002474F  3C59              mov     #5, AR1
  00024751  76B00088          mov     #-5000h, AR0
  00024755  6C0241A1          call    sub_241A1  ; XREF OUT: 0x000241A1:sub_241A1
  00024759  041412            bcc     loc_2476E, T0 != #0  ; XREF OUT: 0x0002476E:loc_2476E
  0002475C  A0AD0028          mov     *AR5(#28h), AC0
  00024760  760F0018          mov     #0F00h, AC1
  00024764  D8AD000024        sub     AC0, *AR5(#24h), AC0
  00024769  120810            cmp     AC0 >= AC1, TC1
  0002476C  6264              bcc     loc_24772, TC1  ; XREF OUT: 0x00024772:loc_24772
loc_2476E:
  ; XREF IN: 0x00024744(Code_Near_Jump), 0x00024759(Code_Near_Jump)
  0002476E  3C14              mov     #1, T0
  00024770  4A02              b       loc_24774  ; XREF OUT: 0x00024774:loc_24774
loc_24772:
  ; XREF IN: 0x0002476C(Code_Near_Jump)
  00024772  3C04              mov     #0, T0
loc_24774:
  ; XREF IN: 0x00024770(Code_Near_Jump)
  00024774  50D4              popboth XAR5
  00024776  4804              ret
