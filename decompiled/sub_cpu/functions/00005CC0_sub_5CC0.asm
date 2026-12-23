; ============================================================================
; Function: sub_5CC0
; Address:  0x00005CC0 - 0x00005E8C (size=460 bytes, chunks=1)
; Callers (1):
;   <- 0x000042E6 (sub_4272) [Code_Near_Call]
; Callees (2):
;   -> 0x00005FA0 (sub_5FA0) [Code_Near_Call]
;   -> 0x000060EC (sub_60EC) [Code_Near_Call]
; ============================================================================

sub_5CC0:
  ; XREF IN: 0x000042E6(Code_Near_Call)
  00005CC0  01106DF2          stm.l   er2-er3, @-sp
  00005CC4  01206DF4          stm.l   er4-er6, @-sp
  00005CC8  79370008          sub.w   #8, r7
  00005CCC  1800              sub.b   r0h, r0h
  00005CCE  7EE47700          bld     #0, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005CD2  6700              bst     #0, r0h
  00005CD4  0C09              mov.b   r0h, r1l
  00005CD6  7709              bld     #0, r1l
  00005CD8  670B              bst     #0, r3l
  00005CDA  1888              sub.b   r0l, r0l
  00005CDC  7EE47710          bld     #1, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005CE0  6708              bst     #0, r0l
  00005CE2  0C89              mov.b   r0l, r1l
  00005CE4  7709              bld     #0, r1l
  00005CE6  671B              bst     #1, r3l
  00005CE8  1800              sub.b   r0h, r0h
  00005CEA  7EE47720          bld     #2, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005CEE  6700              bst     #0, r0h
  00005CF0  0C09              mov.b   r0h, r1l
  00005CF2  7709              bld     #0, r1l
  00005CF4  672B              bst     #2, r3l
  00005CF6  1800              sub.b   r0h, r0h
  00005CF8  7EE47730          bld     #3, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005CFC  6700              bst     #0, r0h
  00005CFE  0C09              mov.b   r0h, r1l
  00005D00  7709              bld     #0, r1l
  00005D02  673B              bst     #3, r3l
  00005D04  1888              sub.b   r0l, r0l
  00005D06  7EE47740          bld     #4, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005D0A  6708              bst     #0, r0l
  00005D0C  0C89              mov.b   r0l, r1l
  00005D0E  7709              bld     #0, r1l
  00005D10  674B              bst     #4, r3l
  00005D12  1800              sub.b   r0h, r0h
  00005D14  7EE47750          bld     #5, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005D18  6700              bst     #0, r0h
  00005D1A  0C09              mov.b   r0h, r1l
  00005D1C  7709              bld     #0, r1l
  00005D1E  675B              bst     #5, r3l
  00005D20  1800              sub.b   r0h, r0h
  00005D22  7EE17700          bld     #0, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00005D26  6700              bst     #0, r0h
  00005D28  0C09              mov.b   r0h, r1l
  00005D2A  7709              bld     #0, r1l
  00005D2C  670D              bst     #0, r5l
  00005D2E  1800              sub.b   r0h, r0h
  00005D30  7EE17730          bld     #3, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00005D34  6700              bst     #0, r0h
  00005D36  0C09              mov.b   r0h, r1l
  00005D38  7709              bld     #0, r1l
  00005D3A  673D              bst     #3, r5l
  00005D3C  1944              sub.w   r4, r4
  00005D3E  0C43              mov.b   r4h, r3h
  00005D40  0C42              mov.b   r4h, r2h
  00005D42  FA01              mov.b   #1, r2l
  00005D44  0C45              mov.b   r4h, r5h
loc_5D46:
  ; XREF IN: 0x00005E1A(Code_Near_Jump)
  00005D46  1899              sub.b   r1l, r1l
  00005D48  770A              bld     #0, r2l
  00005D4A  7FE46700          bst     #0, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005D4E  771A              bld     #1, r2l
  00005D50  7FE46710          bst     #1, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005D54  772A              bld     #2, r2l
  00005D56  7FE46720          bst     #2, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005D5A  773A              bld     #3, r2l
  00005D5C  7FE46730          bst     #3, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005D60  774A              bld     #4, r2l
  00005D62  7FE46740          bst     #4, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005D66  775A              bld     #5, r2l
  00005D68  7FE46750          bst     #5, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005D6C  776A              bld     #6, r2l
  00005D6E  7FE16700          bst     #0, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00005D72  777A              bld     #7, r2l
  00005D74  6709              bst     #0, r1l
  00005D76  7FE16730          bst     #3, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00005D7A  79000043          mov.w   #0x43, r0 ; 'C'
  00005D7E  5E005FA0          jsr     sub_5FA0:24  ; XREF OUT: 0x00005FA0:sub_5FA0
  00005D82  1104              shlr.b  r4h
  00005D84  110C              shlr.b  r4l
  00005D86  1103              shlr.b  r3h
  00005D88  1102              shlr.b  r2h
loc_5D8A:
  ; XREF IN: 0x00005E10(Code_Near_Jump)
  00005D8A  F90A              mov.b   #0xA, r1l
  00005D8C  1888              sub.b   r0l, r0l
  00005D8E  7774              bld     #7, r4h
  00005D90  6708              bst     #0, r0l
  00005D92  6EF80006          mov.b   r0l, @(8+var_2:16,sp)
  00005D96  1888              sub.b   r0l, r0l
  00005D98  777C              bld     #7, r4l
  00005D9A  6708              bst     #0, r0l
  00005D9C  0C86              mov.b   r0l, r6h
  00005D9E  1888              sub.b   r0l, r0l
  00005DA0  7773              bld     #7, r3h
  00005DA2  6708              bst     #0, r0l
  00005DA4  0C8E              mov.b   r0l, r6l
  00005DA6  1888              sub.b   r0l, r0l
  00005DA8  7772              bld     #7, r2h
  00005DAA  6708              bst     #0, r0l
  00005DAC  0C81              mov.b   r0l, r1h
  00005DAE  6EF50004          mov.b   r5h, @(8+var_4:16,sp)
  00005DB2  6E750006          mov.b   @(8+var_2:16,sp), r5h
loc_5DB6:
  ; XREF IN: 0x00005E08(Code_Near_Jump)
  00005DB6  1888              sub.b   r0l, r0l
  00005DB8  7EE97740          bld     #4, @0xFFFFFFE9:8  ; XREF OUT: 0xFFFFFFE9
  00005DBC  6708              bst     #0, r0l
  00005DBE  1558              xor.b   r5h, r0l
  00005DC0  4708              beq     loc_5DCA:8  ; XREF OUT: 0x00005DCA:loc_5DCA
  00005DC2  6E750004          mov.b   @(8+var_4:16,sp), r5h
  00005DC6  7174              bnot    #7, r4h
  00005DC8  4044              bra     loc_5E0E:8  ; XREF OUT: 0x00005E0E:loc_5E0E
loc_5DCA:
  ; XREF IN: 0x00005DC0(Code_Near_Jump)
  00005DCA  1888              sub.b   r0l, r0l
  00005DCC  7EE97750          bld     #5, @0xFFFFFFE9:8  ; XREF OUT: 0xFFFFFFE9
  00005DD0  6708              bst     #0, r0l
  00005DD2  1568              xor.b   r6h, r0l
  00005DD4  4708              beq     loc_5DDE:8  ; XREF OUT: 0x00005DDE:loc_5DDE
  00005DD6  6E750004          mov.b   @(8+var_4:16,sp), r5h
  00005DDA  717C              bnot    #7, r4l
  00005DDC  4030              bra     loc_5E0E:8  ; XREF OUT: 0x00005E0E:loc_5E0E
loc_5DDE:
  ; XREF IN: 0x00005DD4(Code_Near_Jump)
  00005DDE  1888              sub.b   r0l, r0l
  00005DE0  7EE97760          bld     #6, @0xFFFFFFE9:8  ; XREF OUT: 0xFFFFFFE9
  00005DE4  6708              bst     #0, r0l
  00005DE6  15E8              xor.b   r6l, r0l
  00005DE8  4708              beq     loc_5DF2:8  ; XREF OUT: 0x00005DF2:loc_5DF2
  00005DEA  6E750004          mov.b   @(8+var_4:16,sp), r5h
  00005DEE  7173              bnot    #7, r3h
  00005DF0  401C              bra     loc_5E0E:8  ; XREF OUT: 0x00005E0E:loc_5E0E
loc_5DF2:
  ; XREF IN: 0x00005DE8(Code_Near_Jump)
  00005DF2  1888              sub.b   r0l, r0l
  00005DF4  7EE97770          bld     #7, @0xFFFFFFE9:8  ; XREF OUT: 0xFFFFFFE9
  00005DF8  6708              bst     #0, r0l
  00005DFA  1518              xor.b   r1h, r0l
  00005DFC  4708              beq     loc_5E06:8  ; XREF OUT: 0x00005E06:loc_5E06
  00005DFE  6E750004          mov.b   @(8+var_4:16,sp), r5h
  00005E02  7172              bnot    #7, r2h
  00005E04  4008              bra     loc_5E0E:8  ; XREF OUT: 0x00005E0E:loc_5E0E
loc_5E06:
  ; XREF IN: 0x00005DFC(Code_Near_Jump)
  00005E06  1A09              dec.b   r1l
  00005E08  46AC              bne     loc_5DB6:8  ; XREF OUT: 0x00005DB6:loc_5DB6
  00005E0A  6E750004          mov.b   @(8+var_4:16,sp), r5h
loc_5E0E:
  ; XREF IN: 0x00005DC8(Code_Near_Jump), 0x00005DDC(Code_Near_Jump), 0x00005DF0(Code_Near_Jump), 0x00005E04(Code_Near_Jump)
  00005E0E  0C99              mov.b   r1l, r1l
  00005E10  5860FF76          bne     loc_5D8A:16  ; XREF OUT: 0x00005D8A:loc_5D8A
  00005E14  100A              shll.b  r2l
  00005E16  0A05              inc.b   r5h
  00005E18  A508              cmp.b   #8, r5h
  00005E1A  5850FF28          bcs     loc_5D46:16  ; XREF OUT: 0x00005D46:loc_5D46
  00005E1E  0C29              mov.b   r2h, r1l
  00005E20  1709              not.b   r1l
  00005E22  68F9              mov.b   r1l, @sp
  00005E24  1703              not.b   r3h
  00005E26  6EF30001          mov.b   r3h, @(8+var_7:16,sp)
  00005E2A  170C              not.b   r4l
  00005E2C  6EFC0002          mov.b   r4l, @(8+var_6:16,sp)
  00005E30  0FF1              mov.l   sp, er1
  00005E32  0B81              adds    #2, er1
  00005E34  1704              not.b   r4h
  00005E36  6E940001          mov.b   r4h, @(1:16,er1)
  00005E3A  7A0100FFE2B4      mov.l   #unk_FFE2B4, er1  ; XREF OUT: 0x00FFE2B4:unk_FFE2B4
  00005E40  0FF0              mov.l   sp, er0
  00005E42  1AA2              sub.l   er2, er2
  00005E44  FA04              mov.b   #4, r2l
  00005E46  5E0060EC          jsr     sub_60EC:24  ; XREF OUT: 0x000060EC:sub_60EC
  00005E4A  18EE              sub.b   r6l, r6l
  00005E4C  770B              bld     #0, r3l
  00005E4E  7FE46700          bst     #0, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005E52  771B              bld     #1, r3l
  00005E54  7FE46710          bst     #1, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005E58  772B              bld     #2, r3l
  00005E5A  7FE46720          bst     #2, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005E5E  773B              bld     #3, r3l
  00005E60  7FE46730          bst     #3, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005E64  774B              bld     #4, r3l
  00005E66  7FE46740          bst     #4, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005E6A  775B              bld     #5, r3l
  00005E6C  7FE46750          bst     #5, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005E70  770D              bld     #0, r5l
  00005E72  7FE16700          bst     #0, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00005E76  773D              bld     #3, r5l
  00005E78  670E              bst     #0, r6l
  00005E7A  7FE16730          bst     #3, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00005E7E  79170008          add.w   #8, r7
  00005E82  01206D76          ldm.l   @sp+, er4-er6
  00005E86  01106D73          ldm.l   @sp+, er2-er3
  00005E8A  5470              rts
