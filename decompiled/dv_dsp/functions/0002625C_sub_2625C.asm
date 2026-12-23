; ============================================================================
; Function: sub_2625C
; Address:  0x0002625C - 0x00026282 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0x000262B5 (sub_26282) [Code_Near_Call]
; ============================================================================

sub_2625C:
  ; XREF IN: 0x000262B5(Code_Near_Call)
  0002625C  124850            cmp     T0 >= T1, TC1
  0002625F  3C01              mov     #0, AC1
  00026261  046419            bcc     loc_2627D, TC1  ; XREF OUT: 0x0002627D:loc_2627D
  00026264  2645              sub     T0, T1
  00026266  7C0001B5          sub     #1, T1, AR3
  0002626A  52BE              mov     AR3, BRC0
  0002626C  B407              amar    *(AR0+T0)
  0002626E  B427              amar    *(AR1+T0)
  00026270  4B87              || rptblocal loc_26279  ; XREF OUT: 0x00026279:loc_26279
  00026272  8A24              mov     *AR1+, AR3
  00026274  1BB0              || mov *AR0+ << #16, AC0
  00026276  12B0A0            cmp     AR3 == AR2, TC1
loc_26279:
  ; XREF IN: 0x00026270(Data_Informational)
  00026279  2E01              max     AC0, AC1
  0002627B  9EE4              xccpart TC1
loc_2627D:
  ; XREF IN: 0x00026261(Code_Near_Jump)
  0002627D  105900            mant    AC1, AC1
  00026280  4804              ret
