; ============================================================================
; Function: sub_8058FD8
; Address:  0x08058FD8 - 0x0805918A (size=434 bytes, chunks=1)
; Callees (9):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0803E128 (sub_803E128) [Code_Near_Call]
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0803C0DE (sub_803C0DE) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
; Strings referenced (1):
;   0x0805918C: 'STEP'
; ============================================================================

sub_8058FD8:
  ; XREF IN: 0x080408A4(Data_Offset)
  08058FD8  70B5              PUSH    {R4-R6,LR}
  08058FDA  88B0              SUB     SP, SP, #0x20
  08058FDC  0020              MOVS    R0, #0
  08058FDE  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  08058FE2  5820              MOVS    R0, #0x58 ; 'X'
  08058FE4  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  08058FE8  C820              MOVS    R0, #0xC8
  08058FEA  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  08058FEE  0820              MOVS    R0, #8
  08058FF0  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  08058FF4  0220              MOVS    R0, #2
  08058FF6  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  08058FFA  B34C              LDR     R4, =unk_20001044  ; XREF OUT: 0x080592C8:off_80592C8, 0x20001044:unk_20001044
  08058FFC  04F29E05          ADDW    R5, R4, #0x9E
  08059000  1421              MOVS    R1, #0x14
  08059002  2846              MOV     R0, R5
  08059004  D6F790FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059008  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0805900C  0595              STR     R5, [SP,#0x30+var_1C]
  0805900E  0020              MOVS    R0, #0
  08059010  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  08059014  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  08059018  0023              MOVS    R3, #0
  0805901A  0122              MOVS    R2, #1
  0805901C  04A9              ADD     R1, SP, #0x30+var_20
  0805901E  03A8              ADD     R0, SP, #0x30+var_24
  08059020  E1F75FFC          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
  08059024  E5F780F8          BL      sub_803E128  ; XREF OUT: 0x0803E128:sub_803E128
  08059028  A320              MOVS    R0, #0xA3
  0805902A  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0805902E  5B20              MOVS    R0, #0x5B ; '['
  08059030  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  08059034  2220              MOVS    R0, #0x22 ; '"'
  08059036  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0805903A  0020              MOVS    R0, #0
  0805903C  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  08059040  0220              MOVS    R0, #2
  08059042  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  08059046  0120              MOVS    R0, #1
  08059048  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0805904C  0020              MOVS    R0, #0
  0805904E  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  08059052  0FF23815          ADR.W   R5, aStep; "STEP"  ; XREF OUT: 0x0805918C:aStep
  08059056  0521              MOVS    R1, #5
  08059058  2846              MOV     R0, R5
  0805905A  D6F765FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805905E  0146              MOV     R1, R0
  08059060  8DF81810          STRB.W  R1, [SP,#0x30+var_18]
  08059064  0595              STR     R5, [SP,#0x30+var_1C]
  08059066  2846              MOV     R0, R5
  08059068  D6F7EDFF          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0805906C  0022              MOVS    R2, #0
  0805906E  04A9              ADD     R1, SP, #0x30+var_20
  08059070  03A8              ADD     R0, SP, #0x30+var_24
  08059072  E1F7AFFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08059076  A920              MOVS    R0, #0xA9
  08059078  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0805907C  6520              MOVS    R0, #0x65 ; 'e'
  0805907E  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  08059082  1720              MOVS    R0, #0x17
  08059084  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  08059088  0020              MOVS    R0, #0
  0805908A  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0805908E  0220              MOVS    R0, #2
  08059090  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  08059094  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  08059098  0020              MOVS    R0, #0
  0805909A  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  0805909E  0420              MOVS    R0, #4
  080590A0  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  080590A4  04F2B700          ADDW    R0, R4, #0xB7
  080590A8  0590              STR     R0, [SP,#0x30+var_1C]
  080590AA  0421              MOVS    R1, #4
  080590AC  D6F7CBFF          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  080590B0  0022              MOVS    R2, #0
  080590B2  04A9              ADD     R1, SP, #0x30+var_20
  080590B4  03A8              ADD     R0, SP, #0x30+var_24
  080590B6  E1F78DFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080590BA  2620              MOVS    R0, #0x26 ; '&'
  080590BC  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  080590C0  0F20              MOVS    R0, #0xF
  080590C2  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  080590C6  04F29706          ADDW    R6, R4, #0x97
  080590CA  DFF80C5D          LDR.W   R5, =unk_804C168  ; XREF OUT: 0x0804C168:unk_804C168, 0x08059DD8:off_8059DD8
  080590CE  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  080590D2  3328              CMP     R0, #0x33 ; '3'
  080590D4  1CD1              BNE     loc_8059110  ; XREF OUT: 0x08059110:loc_8059110
  080590D6  0120              MOVS    R0, #1
  080590D8  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  080590DC  7120              MOVS    R0, #0x71 ; 'q'
  080590DE  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  080590E2  2921              MOVS    R1, #0x29 ; ')'
  080590E4  03A8              ADD     R0, SP, #0x30+var_24
  080590E6  E1F7D1F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080590EA  0B20              MOVS    R0, #0xB
  080590EC  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  080590F0  7420              MOVS    R0, #0x74 ; 't'
  080590F2  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  080590F6  F07E              LDRB    R0, [R6,#(byte_200010F6 - 0x200010DB)]  ; XREF OUT: 0x200010F6:byte_200010F6
  080590F8  0028              CMP     R0, #0
  080590FA  1ABF              ITTE NE
  080590FC  05F10800          ADDNE.W R0, R5, #8
  08059100  0790              STRNE   R0, [SP,#0x30+var_14]
  08059102  0795              STREQ   R5, [SP,#0x30+var_14]
  08059104  0122              MOVS    R2, #1
  08059106  07A9              ADD     R1, SP, #0x30+var_14
  08059108  03A8              ADD     R0, SP, #0x30+var_24
  0805910A  E1F71EFB          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0805910E  14E0              B       loc_805913A  ; XREF OUT: 0x0805913A:loc_805913A
loc_8059110:
  ; XREF IN: 0x080590D4(Code_Near_Jump)
  08059110  F07E              LDRB    R0, [R6,#(byte_200010F6 - 0x200010DB)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08059112  38B1              CBZ     R0, loc_8059124  ; XREF OUT: 0x08059124:loc_8059124
  08059114  0320              MOVS    R0, #3
  08059116  0290              STR     R0, [SP,#0x30+var_28]
  08059118  0A20              MOVS    R0, #0xA
  0805911A  0190              STR     R0, [SP,#0x30+var_2C]
  0805911C  05F10800          ADD.W   R0, R5, #8
  08059120  0090              STR     R0, [SP,#0x30+var_30]
  08059122  04E0              B       loc_805912E  ; XREF OUT: 0x0805912E:loc_805912E
loc_8059124:
  ; XREF IN: 0x08059112(Code_Near_Jump)
  08059124  0320              MOVS    R0, #3
  08059126  0290              STR     R0, [SP,#0x30+var_28]
  08059128  0A20              MOVS    R0, #0xA
  0805912A  0190              STR     R0, [SP,#0x30+var_2C]
  0805912C  0095              STR     R5, [SP,#0x30+var_30]
loc_805912E:
  ; XREF IN: 0x08059122(Code_Near_Jump)
  0805912E  0F23              MOVS    R3, #0xF
  08059130  2622              MOVS    R2, #0x26 ; '&'
  08059132  7121              MOVS    R1, #0x71 ; 'q'
  08059134  0120              MOVS    R0, #1
  08059136  E2F7D2FF          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
loc_805913A:
  ; XREF IN: 0x0805910E(Code_Near_Jump)
  0805913A  A120              MOVS    R0, #0xA1
  0805913C  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  08059140  7120              MOVS    R0, #0x71 ; 'q'
  08059142  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  08059146  0220              MOVS    R0, #2
  08059148  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0805914C  0120              MOVS    R0, #1
  0805914E  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  08059152  0020              MOVS    R0, #0
  08059154  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  08059158  04F29205          ADDW    R5, R4, #0x92
  0805915C  0521              MOVS    R1, #5
  0805915E  2846              MOV     R0, R5
  08059160  D6F7E2FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059164  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  08059168  0595              STR     R5, [SP,#0x30+var_1C]
  0805916A  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  0805916E  3728              CMP     R0, #0x37 ; '7'
  08059170  0CBF              ITE EQ
  08059172  2921              MOVEQ   R1, #0x29 ; ')'
  08059174  2A21              MOVNE   R1, #0x2A ; '*'
  08059176  0020              MOVS    R0, #0
  08059178  0190              STR     R0, [SP,#0x30+var_2C]
  0805917A  0090              STR     R0, [SP,#0x30+var_30]
  0805917C  0023              MOVS    R3, #0
  0805917E  04AA              ADD     R2, SP, #0x30+var_20
  08059180  03A8              ADD     R0, SP, #0x30+var_24
  08059182  E1F78AFC          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08059186  08B0              ADD     SP, SP, #0x20 ; ' '
  08059188  70BD              POP     {R4-R6,PC}
