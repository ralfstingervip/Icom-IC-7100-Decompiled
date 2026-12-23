; ============================================================================
; Function: sub_1452
; Address:  0x00001452 - 0x00001638 (size=486 bytes, chunks=1)
; Callers (1):
;   <- 0x000016B4 (sub_1674) [Code_Near_Call]
; Callees (9):
;   -> 0x000012AC (sub_12AC) [Code_Near_Call]
;   -> 0x00001346 (sub_1346) [Code_Near_Call]
;   -> 0x00001200 (sub_1200) [Code_Near_Call]
;   -> 0x0000140A (sub_140A) [Code_Near_Call]
;   -> 0x00001272 (sub_1272) [Code_Near_Call]
;   -> 0x0000142E (sub_142E) [Code_Near_Call]
;   -> 0x000016FA (sub_16FA) [Code_Near_Call]
;   -> 0x00FFDF88 (unknown) [Code_Near_Call]
;   -> 0x00FFE00C (unknown) [Code_Near_Call]
; ============================================================================

sub_1452:
  ; XREF IN: 0x000016B4(Code_Near_Call)
  00001452  01106DF2          stm.l   er2-er3, @-sp
  00001456  01206DF4          stm.l   er4-er6, @-sp
  0000145A  79370020          sub.w   #0x20, r7 ; ' '
  0000145E  01006FF10010      mov.l   er1, @(0x20+var_10:16,sp)
  00001464  0F84              mov.l   er0, er4
  00001466  7A030000FFFF      mov.l   #0xFFFF, er3
  0000146C  01006FF30014      mov.l   er3, @(0x20+var_C:16,sp)
  00001472  79060001          mov.w   #1, r6
  00001476  6EF60004          mov.b   r6h, @(0x20+var_1C:16,sp)
  0000147A  0C6D              mov.b   r6h, r5l
  0000147C  7A0000FFE0FC      mov.l   #unk_FFE0FC, er0  ; XREF OUT: 0x00FFE0FC:unk_FFE0FC
  00001482  01006FF00018      mov.l   er0, @(0x20+var_8:16,sp)
  00001488  0C65              mov.b   r6h, r5h
  0000148A  01006FF0001C      mov.l   er0, @(0x20+var_4:16,sp)
  00001490  19DD              sub.w   e5, e5
loc_1492:
  ; XREF IN: 0x000015BA(Code_Near_Jump)
  00001492  0FF0              mov.l   sp, er0
  00001494  7910000E          add.w   #0xE, r0
  00001498  5E0012AC          jsr     sub_12AC:24  ; XREF OUT: 0x000012AC:sub_12AC
  0000149C  0C88              mov.b   r0l, r0l
  0000149E  5860011C          bne     loc_15BE:16  ; XREF OUT: 0x000015BE:loc_15BE
  000014A2  792D0006          cmp.w   #6, e5; switch 7 cases
  000014A6  5820010E          bhi     def_14C0:16; jumptable 000014C0 default case  ; XREF OUT: 0x000015B8:def_14C0
  000014AA  0DD0              mov.w   e5, r0
  000014AC  1770              extu.l  er0
  000014AE  0A80              add.l   er0, er0
  000014B0  78006B200000050A  mov.w   @(jpt_14C0:32,er0), r0  ; XREF OUT: 0x0000050A:jpt_14C0
  000014B8  1770              extu.l  er0
  000014BA  7A10000014C2      add.l   #loc_14C2, er0; jumptable 000014C0 case 0  ; XREF OUT: 0x000014C2:loc_14C2
  000014C0  5900              jmp     @er0; switch jump  ; XREF OUT: 0x000014C2:loc_14C2, 0x000014D0:loc_14D0, 0x000014E0:loc_14E0, 0x00001514:loc_1514
loc_14C2:
  ; XREF IN: 0x000014C0(Code_Near_Jump), 0x0000050A(Data_Offset), 0x000014BA(Data_Offset)
  000014C2  6E78000E          mov.b   @(0x20+var_12:16,sp), r0l; jumptable 000014C0 case 0
  000014C6  586000EE          bne     def_14C0:16; jumptable 000014C0 default case  ; XREF OUT: 0x000015B8:def_14C0
  000014CA  1888              sub.b   r0l, r0l
  000014CC  5A001584          jmp     loc_1584:24  ; XREF OUT: 0x00001584:loc_1584
loc_14D0:
  ; XREF IN: 0x000014C0(Code_Near_Jump), 0x0000050A(Data_Offset)
  000014D0  6E79000E          mov.b   @(0x20+var_12:16,sp), r1l; jumptable 000014C0 case 1
  000014D4  68C9              mov.b   r1l, @er4
  000014D6  6E78000E          mov.b   @(0x20+var_12:16,sp), r0l
  000014DA  1708              not.b   r0l
  000014DC  5A001584          jmp     loc_1584:24  ; XREF OUT: 0x00001584:loc_1584
loc_14E0:
  ; XREF IN: 0x000014C0(Code_Near_Jump), 0x0000050A(Data_Offset)
  000014E0  6E7A000E          mov.b   @(0x20+var_12:16,sp), r2l; jumptable 000014C0 case 2
  000014E4  6EFA0004          mov.b   r2l, @(0x20+var_1C:16,sp)
  000014E8  6840              mov.b   @er4, r0h
  000014EA  6E7A0004          mov.b   @(0x20+var_1C:16,sp), r2l
  000014EE  15A0              xor.b   r2l, r0h
  000014F0  68C0              mov.b   r0h, @er4
  000014F2  F05D              mov.b   #0x5D, r0h ; ']'
  000014F4  01006F720010      mov.l   @(0x20+var_10:16,sp), er2
  000014FA  68A0              mov.b   r0h, @er2
  000014FC  0FF0              mov.l   sp, er0
  000014FE  0B90              adds    #4, er0
  00001500  5E001346          jsr     sub_1346:24  ; XREF OUT: 0x00001346:sub_1346
  00001504  A80A              cmp.b   #0xA, r0l
  00001506  473C              beq     loc_1544:8  ; XREF OUT: 0x00001544:loc_1544
  00001508  F8AA              mov.b   #0xAA, r0l
  0000150A  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
  0000150E  18DD              sub.b   r5l, r5l
  00001510  5A0015AC          jmp     loc_15AC:24  ; XREF OUT: 0x000015AC:loc_15AC
loc_1514:
  ; XREF IN: 0x000014C0(Code_Near_Jump), 0x0000050A(Data_Offset)
  00001514  1AA2              sub.l   er2, er2; jumptable 000014C0 case 3
  00001516  0CDA              mov.b   r5l, r2l
  00001518  0FF0              mov.l   sp, er0
  0000151A  79100006          add.w   #6, r0
  0000151E  0A82              add.l   er0, er2
  00001520  6E79000E          mov.b   @(0x20+var_12:16,sp), r1l
  00001524  68A9              mov.b   r1l, @er2
  00001526  0A0D              inc.b   r5l
  00001528  AD08              cmp.b   #8, r5l
  0000152A  5850008A          bcs     def_14C0:16; jumptable 000014C0 default case  ; XREF OUT: 0x000015B8:def_14C0
  0000152E  0FF0              mov.l   sp, er0
  00001530  79100006          add.w   #6, r0
  00001534  5E00140A          jsr     sub_140A:24  ; XREF OUT: 0x0000140A:sub_140A
  00001538  0C88              mov.b   r0l, r0l
  0000153A  4714              beq     loc_1550:8  ; XREF OUT: 0x00001550:loc_1550
  0000153C  6E780004          mov.b   @(0x20+var_1C:16,sp), r0l
  00001540  A863              cmp.b   #0x63, r0l ; 'c'
  00001542  470C              beq     loc_1550:8  ; XREF OUT: 0x00001550:loc_1550
loc_1544:
  ; XREF IN: 0x00001506(Code_Near_Jump)
  00001544  F8FF              mov.b   #0xFF, r0l
  00001546  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
  0000154A  5E001272          jsr     sub_1272:24  ; XREF OUT: 0x00001272:sub_1272
  0000154E  4068              bra     def_14C0:8; jumptable 000014C0 default case  ; XREF OUT: 0x000015B8:def_14C0
loc_1550:
  ; XREF IN: 0x0000153A(Code_Near_Jump), 0x00001542(Code_Near_Jump)
  00001550  F8AA              mov.b   #0xAA, r0l
  00001552  4030              bra     loc_1584:8  ; XREF OUT: 0x00001584:loc_1584
loc_1554:
  ; XREF IN: 0x000014C0(Code_Near_Jump), 0x0000050A(Data_Offset)
  00001554  6E76000E          mov.b   @(0x20+var_12:16,sp), r6h; jumptable 000014C0 case 4
  00001558  4052              bra     loc_15AC:8  ; XREF OUT: 0x000015AC:loc_15AC
loc_155A:
  ; XREF IN: 0x000014C0(Code_Near_Jump), 0x0000050A(Data_Offset)
  0000155A  6E7A000E          mov.b   @(0x20+var_12:16,sp), r2l; jumptable 000014C0 case 5
  0000155E  01006F71001C      mov.l   @(0x20+var_4:16,sp), er1
  00001564  0F93              mov.l   er1, er3
  00001566  0C60              mov.b   r6h, r0h
  00001568  1888              sub.b   r0l, r0l
  0000156A  1770              extu.l  er0
  0000156C  0A90              add.l   er1, er0
  0000156E  1A91              sub.l   er1, er1
  00001570  0CA9              mov.b   r2l, r1l
  00001572  0A90              add.l   er1, er0
  00001574  1B70              dec.l   #1, er0
  00001576  01006FF00014      mov.l   er0, @(0x20+var_C:16,sp)
  0000157C  0C68              mov.b   r6h, r0l
  0000157E  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
  00001582  0CA8              mov.b   r2l, r0l
loc_1584:
  ; XREF IN: 0x000014CC(Code_Near_Jump), 0x000014DC(Code_Near_Jump), 0x00001552(Code_Near_Jump)
  00001584  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
  00001588  4022              bra     loc_15AC:8  ; XREF OUT: 0x000015AC:loc_15AC
loc_158A:
  ; XREF IN: 0x000014C0(Code_Near_Jump), 0x0000050A(Data_Offset)
  0000158A  01006F720010      mov.l   @(0x20+var_10:16,sp), er2; jumptable 000014C0 case 6
  00001590  010069F2          mov.l   er2, @sp
  00001594  0FC1              mov.l   er4, er1
  00001596  6E78000E          mov.b   @(0x20+var_12:16,sp), r0l
  0000159A  5E00142E          jsr     sub_142E:24  ; XREF OUT: 0x0000142E:sub_142E
  0000159E  68B8              mov.b   r0l, @er3
  000015A0  01006F720014      mov.l   @(0x20+var_C:16,sp), er2
  000015A6  1FA3              cmp.l   er2, er3
  000015A8  450C              bcs     loc_15B6:8  ; XREF OUT: 0x000015B6:loc_15B6
  000015AA  18EE              sub.b   r6l, r6l
loc_15AC:
  ; XREF IN: 0x00001510(Code_Near_Jump), 0x00001558(Code_Near_Jump), 0x00001588(Code_Near_Jump)
  000015AC  0A05              inc.b   r5h
  000015AE  0C58              mov.b   r5h, r0l
  000015B0  1750              extu.w  r0
  000015B2  0D0D              mov.w   r0, e5
  000015B4  4002              bra     def_14C0:8; jumptable 000014C0 default case  ; XREF OUT: 0x000015B8:def_14C0
loc_15B6:
  ; XREF IN: 0x000015A8(Code_Near_Jump)
  000015B6  0B73              inc.l   #1, er3
def_14C0:
  ; XREF IN: 0x000014A6(Code_Near_Jump), 0x000014C6(Code_Near_Jump), 0x0000152A(Code_Near_Jump), 0x0000154E(Code_Near_Jump), 0x000015B4(Code_Near_Jump)
  000015B8  A507              cmp.b   #7, r5h; jumptable 000014C0 default case
  000015BA  5850FED4          bcs     loc_1492:16  ; XREF OUT: 0x00001492:loc_1492
loc_15BE:
  ; XREF IN: 0x0000149E(Code_Near_Jump)
  000015BE  0CEE              mov.b   r6l, r6l
  000015C0  4666              bne     loc_1628:8  ; XREF OUT: 0x00001628:loc_1628
  000015C2  7A0300FFDF80      mov.l   #unk_FFDF80, er3  ; XREF OUT: 0x00FFDF80:unk_FFDF80
  000015C8  7A0000001760      mov.l   #0x1760, er0
  000015CE  0F82              mov.l   er0, er2
  000015D0  7A01000018DC      mov.l   #0x18DC, er1
  000015D6  1A81              sub.l   er0, er1
  000015D8  010069F1          mov.l   er1, @sp
  000015DC  0FB0              mov.l   er3, er0
  000015DE  0FA1              mov.l   er2, er1
  000015E0  5E0016FA          jsr     sub_16FA:24  ; XREF OUT: 0x000016FA:sub_16FA
  000015E4  01006F700018      mov.l   @(0x20+var_8:16,sp), er0
  000015EA  7A1000000500      add.l   #0x500, er0
  000015F0  7A010000054A      mov.l   #0x54A, er1
  000015F6  1AC4              sub.l   er4, er4
  000015F8  FC28              mov.b   #0x28, r4l ; '('
  000015FA  010069F4          mov.l   er4, @sp
  000015FE  5E0016FA          jsr     sub_16FA:24  ; XREF OUT: 0x000016FA:sub_16FA
  00001602  5EFFDF88          jsr     unk_FFDF88:24  ; XREF OUT: 0x00FFDF88:unk_FFDF88
  00001606  0C8E              mov.b   r0l, r6l
  00001608  461E              bne     loc_1628:8  ; XREF OUT: 0x00001628:loc_1628
  0000160A  1888              sub.b   r0l, r0l
  0000160C  5EFFE00C          jsr     unk_FFE00C:24  ; XREF OUT: 0x00FFE00C:unk_FFE00C
  00001610  0C88              mov.b   r0l, r0l
  00001612  4608              bne     loc_161C:8  ; XREF OUT: 0x0000161C:loc_161C
  00001614  F8AA              mov.b   #0xAA, r0l
  00001616  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
  0000161A  400C              bra     loc_1628:8  ; XREF OUT: 0x00001628:loc_1628
loc_161C:
  ; XREF IN: 0x00001612(Code_Near_Jump)
  0000161C  F8FF              mov.b   #0xFF, r0l
  0000161E  5E001200          jsr     sub_1200:24  ; XREF OUT: 0x00001200:sub_1200
  00001622  5E001272          jsr     sub_1272:24  ; XREF OUT: 0x00001272:sub_1272
  00001626  FE01              mov.b   #1, r6l
loc_1628:
  ; XREF IN: 0x000015C0(Code_Near_Jump), 0x00001608(Code_Near_Jump), 0x0000161A(Code_Near_Jump)
  00001628  0CE8              mov.b   r6l, r0l
  0000162A  79170020          add.w   #0x20, r7 ; ' '
  0000162E  01206D76          ldm.l   @sp+, er4-er6
  00001632  01106D73          ldm.l   @sp+, er2-er3
  00001636  5470              rts
