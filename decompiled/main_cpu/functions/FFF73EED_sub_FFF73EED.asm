; ============================================================================
; Function: sub_FFF73EED
; Address:  0xFFF73EED - 0xFFF73FA3 (size=182 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF73FF8 (sub_FFF73FA3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF73DAD (sub_FFF73DAD) [Code_Near_Call]
;   -> 0xFFF73E8F (sub_FFF73E8F) [Code_Near_Call]
; ============================================================================

sub_FFF73EED:
  ; XREF IN: 0xFFF73FF8(Code_Near_Call)
  FFF73EED  6E6D              pushm   r6-r13
  FFF73EEF  6080              sub     #8, sp
  FFF73EF1  F80600            mov.l   #0, 8+var_8[sp]
  FFF73EF4  EF49              mov.l   r4, r9
  FFF73EF6  EF3B              mov.l   r3, r11
  FFF73EF8  EF1C              mov.l   r1, r12
  FFF73EFA  EF27              mov.l   r2, r7
  FFF73EFC  F426              btst    #6, [r2].b
  FFF73EFE  3A9B00            beq.w   loc_FFF73F99  ; XREF OUT: 0xFFF73F99:loc_FFF73F99
  FFF73F01  EF03              mov.l   sp, r3
  FFF73F03  EF92              mov.l   r9, r2
  FFF73F05  EF71              mov.l   r7, r1
  FFF73F07  39A6FE            bsr.w   sub_FFF73DAD  ; XREF OUT: 0xFFF73DAD:sub_FFF73DAD
  FFF73F0A  EDC50D            mov.l   34h[r12], r5
  FFF73F0D  ED960B            mov.l   2Ch[r9], r6
  FFF73F10  587A              movu.b  [r7], r10
  FFF73F12  ED5D1E            mov.l   78h[r5], r13
  FFF73F15  716620            add     #20h, r6, r6 ; ' '
  FFF73F18  7A6A              bclr    #6, r10
  FFF73F1A  A008              mov.l   sp, 8+var_4[sp]
  FFF73F1C  2E3E              bra.b   loc_FFF73F5A  ; XREF OUT: 0xFFF73F5A:loc_FFF73F5A
loc_FFF73F1E:
  ; XREF IN: 0xFFF73F5C(Code_Near_Jump)
  FFF73F1E  EFC1              mov.l   r12, r1
  FFF73F20  EFB3              mov.l   r11, r3
  FFF73F22  EF62              mov.l   r6, r2
  FFF73F24  396BFF            bsr.w   sub_FFF73E8F  ; XREF OUT: 0xFFF73E8F:sub_FFF73E8F
  FFF73F27  6101              cmp     #0, r1
  FFF73F29  2977              blt.b   loc_FFF73FA0  ; XREF OUT: 0xFFF73FA0:loc_FFF73FA0
  FFF73F2B  755120            cmp     #20h, r1 ; ' '
  FFF73F2E  236B              bltu.b  loc_FFF73F99  ; XREF OUT: 0xFFF73F99:loc_FFF73F99
  FFF73F30  EDD522            mov.l   88h[r13], r5
  FFF73F33  EDB701            mov.l   4[r11], r7
  FFF73F36  6015              sub     #1, r5
  FFF73F38  5365              and     r6, r5
  FFF73F3A  4B57              add     r5, r7
  FFF73F3C  B2FD              movu.b  0Bh[r7], r5
  FFF73F3E  75253F            and     #3Fh, r5 ; '?'
  FFF73F41  61F5              cmp     #0Fh, r5
  FFF73F43  2156              bne.b   loc_FFF73F99  ; XREF OUT: 0xFFF73F99:loc_FFF73F99
  FFF73F45  71A8FF            add     #-1, r10, r8
  FFF73F48  4478              cmp     [r7], r8
  FFF73F4A  214F              bne.b   loc_FFF73F99  ; XREF OUT: 0xFFF73F99:loc_FFF73F99
  FFF73F4C  A80B              mov.l   8+var_4[sp], r3
  FFF73F4E  EF92              mov.l   r9, r2
  FFF73F50  EF71              mov.l   r7, r1
  FFF73F52  395BFE            bsr.w   sub_FFF73DAD  ; XREF OUT: 0xFFF73DAD:sub_FFF73DAD
  FFF73F55  EF8A              mov.l   r8, r10
  FFF73F57  716620            add     #20h, r6, r6 ; ' '
loc_FFF73F5A:
  ; XREF IN: 0xFFF73F1C(Code_Near_Jump)
  FFF73F5A  611A              cmp     #1, r10
  FFF73F5C  2AC2              bgt.b   loc_FFF73F1E  ; XREF OUT: 0xFFF73F1E:loc_FFF73F1E
  FFF73F5E  E1C903            mov.l   0Ch[r12], [r9]
  FFF73F61  6604              mov.l   #0, r4
  FFF73F63  E79401            mov.l   r4, 4[r9]
  FFF73F66  ED9502            mov.l   8[r9], r5
  FFF73F69  068805            add     [sp].l, r5
  FFF73F6C  C354              mov.b   r4, [r5]
  FFF73F6E  EC05              mov.l   8+var_8[sp], r5
  FFF73F70  D79506            mov.w   r5, 0Ch[r9]
  FFF73F73  F9940E03          mov.b   #3, 0Eh[r9]
  FFF73F77  E79404            mov.l   r4, 10h[r9]
  FFF73F7A  E79405            mov.l   r4, 14h[r9]
  FFF73F7D  E79406            mov.l   r4, 18h[r9]
  FFF73F80  E79407            mov.l   r4, 1Ch[r9]
  FFF73F83  E79408            mov.l   r4, 20h[r9]
  FFF73F86  B37D              movu.b  0Dh[r7], r5
  FFF73F88  E7950A            mov.l   r5, 28h[r9]
  FFF73F8B  F996090F          mov.l   #0Fh, 24h[r9]
  FFF73F8F  E7960C            mov.l   r6, 30h[r9]
  FFF73F92  0681960B          sub     2Ch[r9].l, r6
  FFF73F96  EF61              mov.l   r6, r1
  FFF73F98  08                bra.s   loc_FFF73FA0  ; XREF OUT: 0xFFF73FA0:loc_FFF73FA0
loc_FFF73F99:
  ; XREF IN: 0xFFF73EFE(Code_Near_Jump), 0xFFF73F2E(Code_Near_Jump), 0xFFF73F43(Code_Near_Jump), 0xFFF73F4A(Code_Near_Jump)
  FFF73F99  FB1AFDB9          mov.l   #-4603h, r1
  FFF73F9D  3F6D0A            rtsd    #28h, r6-r13 ; '('
loc_FFF73FA0:
  ; XREF IN: 0xFFF73F29(Code_Near_Jump), 0xFFF73F98(Code_Near_Jump)
  FFF73FA0  3F6D0A            rtsd    #28h, r6-r13
