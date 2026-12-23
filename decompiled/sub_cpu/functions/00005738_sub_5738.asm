; ============================================================================
; Function: sub_5738
; Address:  0x00005738 - 0x00005972 (size=570 bytes, chunks=1)
; Callers (1):
;   <- 0x00004B20 (sub_4272) [Code_Near_Call]
; Callees (5):
;   -> 0x000060EC (sub_60EC) [Code_Near_Call]
;   -> 0x000044F4 (sub_44F4) [Code_Near_Call]
;   -> 0x00006154 (sub_6154) [Code_Near_Call]
;   -> 0x0000617E (sub_617E) [Code_Near_Call]
;   -> 0x000049B6 (sub_49B6) [Code_Near_Call]
; ============================================================================

sub_5738:
  ; XREF IN: 0x00004B20(Code_Near_Call)
  00005738  01006DF2          push.l  er2
  0000573C  01206DF4          stm.l   er4-er6, @-sp
  00005740  79370020          sub.w   #0x20, r7 ; ' '
  00005744  0FF1              mov.l   sp, er1
  00005746  0B91              adds    #4, er1
  00005748  7A00000062DC      mov.l   #0x62DC, er0
  0000574E  1AA2              sub.l   er2, er2
  00005750  FA14              mov.b   #0x14, r2l
  00005752  5E0060EC          jsr     sub_60EC:24  ; XREF OUT: 0x000060EC:sub_60EC
  00005756  0FF1              mov.l   sp, er1
  00005758  79110018          add.w   #0x18, r1
  0000575C  7A00000062F0      mov.l   #0x62F0, er0
  00005762  1AA2              sub.l   er2, er2
  00005764  FA08              mov.b   #8, r2l
  00005766  5E0060EC          jsr     sub_60EC:24  ; XREF OUT: 0x000060EC:sub_60EC
  0000576A  6A10E1D77340      btst    #4, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00005770  587001F0          beq     loc_5964:16  ; XREF OUT: 0x00005964:loc_5964
  00005774  5E0044F4          jsr     sub_44F4:24  ; XREF OUT: 0x000044F4:sub_44F4
  00005778  0C88              mov.b   r0l, r0l
  0000577A  586001E6          bne     loc_5964:16  ; XREF OUT: 0x00005964:loc_5964
  0000577E  6A18E1D77240      bclr    #4, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00005784  F101              mov.b   #1, r1h
  00005786  F8FC              mov.b   #0xFC, r0l
  00005788  7A0500FFE102      mov.l   #byte_FFE102, er5  ; XREF OUT: 0x00FFE102:byte_FFE102
  0000578E  68D8              mov.b   r0l, @er5  ; XREF OUT: 0x00FFE102:byte_FFE102
  00005790  6A00E141          mov.b   @0xFFFFE141:16, r0h  ; XREF OUT: 0xFFFFE141
  00005794  7350              btst    #5, r0h
  00005796  58700158          beq     loc_58F2:16  ; XREF OUT: 0x000058F2:loc_58F2
  0000579A  1822              sub.b   r2h, r2h
  0000579C  6A82E152          mov.b   r2h, @0xFFFFE152:16  ; XREF OUT: 0xFFFFE152
  000057A0  7A0400FFE153      mov.l   #unk_FFE153, er4  ; XREF OUT: 0x00FFE153:unk_FFE153
  000057A6  0FC0              mov.l   er4, er0
  000057A8  7A0100FFE2B4      mov.l   #unk_FFE2B4, er1  ; XREF OUT: 0x00FFE2B4:unk_FFE2B4
  000057AE  1AE6              sub.l   er6, er6
  000057B0  FE04              mov.b   #4, r6l
  000057B2  010069F6          mov.l   er6, @sp
  000057B6  5E006154          jsr     sub_6154:24  ; XREF OUT: 0x00006154:sub_6154
  000057BA  FA02              mov.b   #2, r2l
  000057BC  6A0EE152          mov.b   @0xFFFFE152:16, r6l  ; XREF OUT: 0xFFFFE152
  000057C0  6EDE0001          mov.b   r6l, @(1:16,er5)
loc_57C4:
  ; XREF IN: 0x000057FA(Code_Near_Jump)
  000057C4  0CA9              mov.b   r2l, r1l
  000057C6  0A0A              inc.b   r2l
  000057C8  1A80              sub.l   er0, er0
  000057CA  0C98              mov.b   r1l, r0l
  000057CC  0AD0              add.l   er5, er0
  000057CE  0F86              mov.l   er0, er6
  000057D0  1A80              sub.l   er0, er0
  000057D2  0C28              mov.b   r2h, r0l
  000057D4  0AC0              add.l   er4, er0
  000057D6  6809              mov.b   @er0, r1l
  000057D8  A9FB              cmp.b   #0xFB, r1l
  000057DA  4518              bcs     loc_57F4:8  ; XREF OUT: 0x000057F4:loc_57F4
  000057DC  F8FF              mov.b   #0xFF, r0l
  000057DE  68E8              mov.b   r0l, @er6
  000057E0  0CA1              mov.b   r2l, r1h
  000057E2  0A0A              inc.b   r2l
  000057E4  E90F              and.b   #0xF, r1l
  000057E6  1A80              sub.l   er0, er0
  000057E8  0C18              mov.b   r1h, r0l
  000057EA  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  000057F2  4002              bra     loc_57F6:8  ; XREF OUT: 0x000057F6:loc_57F6
loc_57F4:
  ; XREF IN: 0x000057DA(Code_Near_Jump)
  000057F4  68E9              mov.b   r1l, @er6
loc_57F6:
  ; XREF IN: 0x000057F2(Code_Near_Jump)
  000057F6  0A02              inc.b   r2h
  000057F8  A204              cmp.b   #4, r2h
  000057FA  45C8              bcs     loc_57C4:8  ; XREF OUT: 0x000057C4:loc_57C4
  000057FC  0CA1              mov.b   r2l, r1h
  000057FE  0A01              inc.b   r1h
  00005800  6E790010          mov.b   @(0x20+var_10:16,sp), r1l
  00005804  1A80              sub.l   er0, er0
  00005806  0CA8              mov.b   r2l, r0l
  00005808  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  00005810  0C1A              mov.b   r1h, r2l
  00005812  0A01              inc.b   r1h
  00005814  6E790012          mov.b   @(0x20+var_E:16,sp), r1l
  00005818  0CA8              mov.b   r2l, r0l
  0000581A  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  00005822  0C1A              mov.b   r1h, r2l
  00005824  0A01              inc.b   r1h
  00005826  0C12              mov.b   r1h, r2h
  00005828  6E790013          mov.b   @(0x20+var_D:16,sp), r1l
  0000582C  0CA8              mov.b   r2l, r0l
  0000582E  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  00005836  0A02              inc.b   r2h
  00005838  0C2A              mov.b   r2h, r2l
  0000583A  6E790015          mov.b   @(0x20+var_B:16,sp), r1l
  0000583E  0C18              mov.b   r1h, r0l
  00005840  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  00005848  0A0A              inc.b   r2l
  0000584A  0CA1              mov.b   r2l, r1h
  0000584C  6E790016          mov.b   @(0x20+var_A:16,sp), r1l
  00005850  0C28              mov.b   r2h, r0l
  00005852  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  0000585A  0A01              inc.b   r1h
  0000585C  0C12              mov.b   r1h, r2h
  0000585E  6E790017          mov.b   @(0x20+var_9:16,sp), r1l
  00005862  0CA8              mov.b   r2l, r0l
  00005864  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  0000586C  0A02              inc.b   r2h
  0000586E  0C2A              mov.b   r2h, r2l
  00005870  6E790018          mov.b   @(0x20+var_8:16,sp), r1l
  00005874  0C18              mov.b   r1h, r0l
  00005876  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  0000587E  0A0A              inc.b   r2l
  00005880  0CA1              mov.b   r2l, r1h
  00005882  6E79001A          mov.b   @(0x20+var_6:16,sp), r1l
  00005886  0C28              mov.b   r2h, r0l
  00005888  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  00005890  0A01              inc.b   r1h
  00005892  0C12              mov.b   r1h, r2h
  00005894  6E79001B          mov.b   @(0x20+var_5:16,sp), r1l
  00005898  0CA8              mov.b   r2l, r0l
  0000589A  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  000058A2  0A02              inc.b   r2h
  000058A4  0C2A              mov.b   r2h, r2l
  000058A6  6E79001D          mov.b   @(0x20+var_3:16,sp), r1l
  000058AA  0C18              mov.b   r1h, r0l
  000058AC  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  000058B4  0A0A              inc.b   r2l
  000058B6  0CA1              mov.b   r2l, r1h
  000058B8  6E79001E          mov.b   @(0x20+var_2:16,sp), r1l
  000058BC  0C28              mov.b   r2h, r0l
  000058BE  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  000058C6  0A01              inc.b   r1h
  000058C8  0C12              mov.b   r1h, r2h
  000058CA  6E79001F          mov.b   @(0x20+var_1:16,sp), r1l
  000058CE  0CA8              mov.b   r2l, r0l
  000058D0  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  000058D8  0C18              mov.b   r1h, r0l
  000058DA  0AD0              add.l   er5, er0
  000058DC  1AE6              sub.l   er6, er6
  000058DE  FE10              mov.b   #0x10, r6l
  000058E0  010069F6          mov.l   er6, @sp
  000058E4  1911              sub.w   r1, r1
  000058E6  5E00617E          jsr     sub_617E:24  ; XREF OUT: 0x0000617E:sub_617E
  000058EA  8210              add.b   #0x10, r2h
  000058EC  0C21              mov.b   r2h, r1h
  000058EE  6A00E141          mov.b   @0xFFFFE141:16, r0h  ; XREF OUT: 0xFFFFE141
loc_58F2:
  ; XREF IN: 0x00005796(Code_Near_Jump)
  000058F2  7340              btst    #4, r0h
  000058F4  4734              beq     loc_592A:8  ; XREF OUT: 0x0000592A:loc_592A
  000058F6  7350              btst    #5, r0h
  000058F8  4618              bne     loc_5912:8  ; XREF OUT: 0x00005912:loc_5912
  000058FA  F820              mov.b   #0x20, r0l ; ' '
  000058FC  6A88E152          mov.b   r0l, @0xFFFFE152:16  ; XREF OUT: 0xFFFFE152
  00005900  0C1A              mov.b   r1h, r2l
  00005902  0A01              inc.b   r1h
  00005904  0C89              mov.b   r0l, r1l
  00005906  1A80              sub.l   er0, er0
  00005908  0CA8              mov.b   r2l, r0l
  0000590A  78006AA900FFE102  mov.b   r1l, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
loc_5912:
  ; XREF IN: 0x000058F8(Code_Near_Jump)
  00005912  6A08E173          mov.b   @0xFFFFE173:16, r0l  ; XREF OUT: 0xFFFFE173
  00005916  E83F              and.b   #0x3F, r0l
  00005918  0C8A              mov.b   r0l, r2l
  0000591A  6A88E173          mov.b   r0l, @0xFFFFE173:16  ; XREF OUT: 0xFFFFE173
  0000591E  0C19              mov.b   r1h, r1l
  00005920  0A01              inc.b   r1h
  00005922  1A80              sub.l   er0, er0
  00005924  0C98              mov.b   r1l, r0l
  00005926  0AD0              add.l   er5, er0
  00005928  688A              mov.b   r2l, @er0
loc_592A:
  ; XREF IN: 0x000058F4(Code_Near_Jump)
  0000592A  0C12              mov.b   r1h, r2h
  0000592C  0A01              inc.b   r1h
  0000592E  0C1A              mov.b   r1h, r2l
  00005930  F1FE              mov.b   #0xFE, r1h
  00005932  1A80              sub.l   er0, er0
  00005934  0C28              mov.b   r2h, r0l
  00005936  78006AA100FFE102  mov.b   r1h, @(byte_FFE102:32,er0)  ; XREF OUT: 0x00FFE102:byte_FFE102
  0000593E  AA02              cmp.b   #2, r2l
  00005940  4322              bls     loc_5964:8  ; XREF OUT: 0x00005964:loc_5964
  00005942  7A0000FFE102      mov.l   #byte_FFE102, er0  ; XREF OUT: 0x00FFE102:byte_FFE102
  00005948  0CA9              mov.b   r2l, r1l
  0000594A  5E0049B6          jsr     sub_49B6:24  ; XREF OUT: 0x000049B6:sub_49B6
  0000594E  0C88              mov.b   r0l, r0l
  00005950  4608              bne     loc_595A:8  ; XREF OUT: 0x0000595A:loc_595A
  00005952  6A18E1D77040      bset    #4, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00005958  400A              bra     loc_5964:8  ; XREF OUT: 0x00005964:loc_5964
loc_595A:
  ; XREF IN: 0x00005950(Code_Near_Jump)
  0000595A  6A08E141          mov.b   @0xFFFFE141:16, r0l  ; XREF OUT: 0xFFFFE141
  0000595E  E8CF              and.b   #0xCF, r0l
  00005960  6A88E141          mov.b   r0l, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
loc_5964:
  ; XREF IN: 0x00005770(Code_Near_Jump), 0x0000577A(Code_Near_Jump), 0x00005940(Code_Near_Jump), 0x00005958(Code_Near_Jump)
  00005964  79170020          add.w   #0x20, r7 ; ' '
  00005968  01206D76          ldm.l   @sp+, er4-er6
  0000596C  01006D72          pop.l   er2
  00005970  5470              rts
