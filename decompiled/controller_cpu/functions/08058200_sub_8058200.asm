; ============================================================================
; Function: sub_8058200
; Address:  0x08058200 - 0x0805830C (size=268 bytes, chunks=1)
; Callees (6):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802E3E8 (sub_802E3E8) [Code_Near_Call]
;   -> 0x0803B1EC (sub_803B1EC) [Code_Near_Call]
;   -> 0x0802ED60 (sub_802ED60) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x08058FC8 (sub_8058ED2) [Code_Near_Jump]
; ============================================================================

sub_8058200:
  ; XREF IN: 0x08040864(Data_Offset)
  08058200  F0B5              PUSH    {R4-R7,LR}
  08058202  85B0              SUB     SP, SP, #0x14
  08058204  2226              MOVS    R6, #0x22 ; '"'
  08058206  9720              MOVS    R0, #0x97
  08058208  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0805820C  6920              MOVS    R0, #0x69 ; 'i'
  0805820E  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  08058212  2E20              MOVS    R0, #0x2E ; '.'
  08058214  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  08058218  1520              MOVS    R0, #0x15
  0805821A  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  0805821E  0020              MOVS    R0, #0
  08058220  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  08058224  DFF87C45          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080587A4:off_80587A4, 0x20001044:unk_20001044
  08058228  04F2B305          ADDW    R5, R4, #0xB3
  0805822C  0295              STR     R5, [SP,#0x28+var_20]
  0805822E  0821              MOVS    R1, #8
  08058230  2846              MOV     R0, R5
  08058232  D7F779FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058236  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805823A  0020              MOVS    R0, #0
  0805823C  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  08058240  0298              LDR     R0, [SP,#0x28+var_20]
  08058242  0028              CMP     R0, #0
  08058244  3CD0              BEQ     loc_80582C0  ; XREF OUT: 0x080582C0:loc_80582C0
  08058246  94F8B200          LDRB.W  R0, [R4,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  0805824A  0128              CMP     R0, #1
  0805824C  13D1              BNE     loc_8058276  ; XREF OUT: 0x08058276:loc_8058276
  0805824E  2546              MOV     R5, R4
  08058250  0827              MOVS    R7, #8
loc_8058252:
  ; XREF IN: 0x08058272(Code_Near_Jump)
  08058252  5F22              MOVS    R2, #0x5F ; '_'
  08058254  F1B2              UXTB    R1, R6
  08058256  95F8B300          LDRB.W  R0, [R5,#0xB3]
  0805825A  D6F7C5F8          BL      sub_802E3E8  ; XREF OUT: 0x0802E3E8:sub_802E3E8
  0805825E  0920              MOVS    R0, #9
  08058260  95F8B310          LDRB.W  R1, [R5,#0xB3]
  08058264  2E29              CMP     R1, #0x2E ; '.'
  08058266  08BF              IT EQ
  08058268  0220              MOVEQ   R0, #2
  0805826A  801C              ADDS    R0, R0, #2
  0805826C  8619              ADDS    R6, R0, R6
  0805826E  6D1C              ADDS    R5, R5, #1
  08058270  7F1E              SUBS    R7, R7, #1
  08058272  EED1              BNE     loc_8058252  ; XREF OUT: 0x08058252:loc_8058252
  08058274  24E0              B       loc_80582C0  ; XREF OUT: 0x080582C0:loc_80582C0
loc_8058276:
  ; XREF IN: 0x0805824C(Code_Near_Jump)
  08058276  18BB              CBNZ    R0, loc_80582C0  ; XREF OUT: 0x080582C0:loc_80582C0
  08058278  8DF80060          STRB.W  R6, [SP,#0x28+var_28]
  0805827C  5F20              MOVS    R0, #0x5F ; '_'
  0805827E  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  08058282  0920              MOVS    R0, #9
  08058284  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  08058288  0D20              MOVS    R0, #0xD
  0805828A  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  0805828E  0020              MOVS    R0, #0
  08058290  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  08058294  0295              STR     R5, [SP,#0x28+var_20]
  08058296  0821              MOVS    R1, #8
  08058298  2846              MOV     R0, R5
  0805829A  D7F745FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805829E  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  080582A2  0220              MOVS    R0, #2
  080582A4  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  080582A8  8DF80D60          STRB.W  R6, [SP,#0x28+var_1B]
  080582AC  0022              MOVS    R2, #0
  080582AE  01A9              ADD     R1, SP, #0x28+var_24
  080582B0  00A8              ADD     R0, SP, #0x28+var_28
  080582B2  E2F79BFF          BL      sub_803B1EC  ; XREF OUT: 0x0803B1EC:sub_803B1EC
  080582B6  0022              MOVS    R2, #0
  080582B8  6421              MOVS    R1, #0x64 ; 'd'
  080582BA  8620              MOVS    R0, #0x86
  080582BC  D6F750FD          BL      sub_802ED60  ; XREF OUT: 0x0802ED60:sub_802ED60
loc_80582C0:
  ; XREF IN: 0x08058244(Code_Near_Jump), 0x08058274(Code_Near_Jump), 0x08058276(Code_Near_Jump)
  080582C0  0020              MOVS    R0, #0
  080582C2  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  080582C6  6720              MOVS    R0, #0x67 ; 'g'
  080582C8  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  080582CC  C820              MOVS    R0, #0xC8
  080582CE  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  080582D2  0820              MOVS    R0, #8
  080582D4  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  080582D8  0220              MOVS    R0, #2
  080582DA  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  080582DE  04F29E04          ADDW    R4, R4, #0x9E
  080582E2  1421              MOVS    R1, #0x14
  080582E4  2046              MOV     R0, R4
  080582E6  D7F71FFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080582EA  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  080582EE  0294              STR     R4, [SP,#0x28+var_20]
  080582F0  0120              MOVS    R0, #1
  080582F2  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  080582F6  0020              MOVS    R0, #0
  080582F8  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  080582FC  0023              MOVS    R3, #0
  080582FE  0322              MOVS    R2, #3
  08058300  01A9              ADD     R1, SP, #0x28+var_24
  08058302  00A8              ADD     R0, SP, #0x28+var_28
  08058304  E2F7EDFA          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
  08058308  00F05EBE          B.W     loc_8058FC8  ; XREF OUT: 0x08058FC8:loc_8058FC8
