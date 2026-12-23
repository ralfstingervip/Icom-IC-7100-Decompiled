; ============================================================================
; Function: sub_8035074
; Address:  0x08035074 - 0x0803520E (size=410 bytes, chunks=1)
; Callees (7):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x080401BC (sub_80401BC) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x0803BD58 (sub_803BD58) [Code_Near_Call]
;   -> 0x08040234 (sub_8040234) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; ============================================================================

sub_8035074:
  ; XREF IN: 0x0804076C(Data_Offset)
  08035074  F0B5              PUSH    {R4-R7,LR}
  08035076  87B0              SUB     SP, SP, #0x1C
  08035078  02AA              ADD     R2, SP, #0x30+var_28
  0803507A  0021              MOVS    R1, #0
  0803507C  0DF10900          ADD.W   R0, SP, #0x30+var_27
  08035080  0BF011FA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08035084  B648              LDR     R0, =unk_20001044  ; XREF OUT: 0x08035360:off_8035360, 0x20001044:unk_20001044
  08035086  00F22704          ADDW    R4, R0, #0x27 ; '''
  0803508A  6179              LDRB    R1, [R4,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  0803508C  2279              LDRB    R2, [R4,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  0803508E  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08035092  E178              LDRB    R1, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08035094  A278              LDRB    R2, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08035096  02EB0121          ADD.W   R1, R2, R1,LSL#8
  0803509A  6278              LDRB    R2, [R4,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  0803509C  90F82760          LDRB.W  R6, [R0,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080350A0  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  080350A4  DFF88C5B          LDR.W   R5, =unk_80559A4  ; XREF OUT: 0x08035C34:off_8035C34, 0x080559A4:unk_80559A4
  080350A8  06EB0227          ADD.W   R7, R6, R2,LSL#8
  080350AC  4FF4827C          MOV.W   R12, #0x104
  080350B0  BFB2              UXTH    R7, R7
  080350B2  6745              CMP     R7, R12
  080350B4  0FD3              BCC     loc_80350D6  ; XREF OUT: 0x080350D6:loc_80350D6
  080350B6  42F26602          MOVW    R2, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  080350BA  525D              LDRB    R2, [R2,R5]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  080350BC  0192              STR     R2, [SP,#0x30+var_2C]
  080350BE  89B2              UXTH    R1, R1
  080350C0  0091              STR     R1, [SP,#0x30+var_30]
  080350C2  9BB2              UXTH    R3, R3
  080350C4  0122              MOVS    R2, #1
  080350C6  9DF80910          LDRB.W  R1, [SP,#0x30+var_27]
  080350CA  42F26C06          MOVW    R6, #0x206C
  080350CE  05EBC000          ADD.W   R0, R5, R0,LSL#3
  080350D2  3058              LDR     R0, [R6,R0]
  080350D4  0EE0              B       loc_80350F4  ; XREF OUT: 0x080350F4:loc_80350F4
loc_80350D6:
  ; XREF IN: 0x080350B4(Code_Near_Jump)
  080350D6  06EB0222          ADD.W   R2, R6, R2,LSL#8
  080350DA  05EB4215          ADD.W   R5, R5, R2,LSL#5
  080350DE  AA79              LDRB    R2, [R5,#6]
  080350E0  0192              STR     R2, [SP,#0x30+var_2C]
  080350E2  89B2              UXTH    R1, R1
  080350E4  0091              STR     R1, [SP,#0x30+var_30]
  080350E6  9BB2              UXTH    R3, R3
  080350E8  0122              MOVS    R2, #1
  080350EA  9DF80910          LDRB.W  R1, [SP,#0x30+var_27]
  080350EE  05EBC000          ADD.W   R0, R5, R0,LSL#3
  080350F2  C068              LDR     R0, [R0,#0xC]
loc_80350F4:
  ; XREF IN: 0x080350D4(Code_Near_Jump)
  080350F4  0BF062F8          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  080350F8  0C22              MOVS    R2, #0xC
  080350FA  2146              MOV     R1, R4
  080350FC  04A8              ADD     R0, SP, #0x30+var_20
  080350FE  FBF7C3FA          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08035102  0020              MOVS    R0, #0
  08035104  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  08035108  0F20              MOVS    R0, #0xF
  0803510A  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803510E  A520              MOVS    R0, #0xA5
  08035110  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  08035114  7120              MOVS    R0, #0x71 ; 'q'
  08035116  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0803511A  04AB              ADD     R3, SP, #0x30+var_20
  0803511C  9DF80820          LDRB.W  R2, [SP,#0x30+var_28]
  08035120  0221              MOVS    R1, #2
  08035122  03A8              ADD     R0, SP, #0x30+var_24
  08035124  06F018FE          BL      sub_803BD58  ; XREF OUT: 0x0803BD58:sub_803BD58
  08035128  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  0803512A  A178              LDRB    R1, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  0803512C  01EB0021          ADD.W   R1, R1, R0,LSL#8
  08035130  89B2              UXTH    R1, R1
  08035132  6079              LDRB    R0, [R4,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  08035134  2279              LDRB    R2, [R4,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  08035136  02EB0020          ADD.W   R0, R2, R0,LSL#8
  0803513A  80B2              UXTH    R0, R0
  0803513C  0BF07AF8          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  08035140  E07A              LDRB    R0, [R4,#(byte_20001076 - 0x2000106B)]  ; XREF OUT: 0x20001076:byte_20001076
  08035142  0128              CMP     R0, #1
  08035144  1CBF              ITT NE
  08035146  A07A              LDRBNE  R0, [R4,#(byte_20001075 - 0x2000106B)]  ; XREF OUT: 0x20001075:byte_20001075
  08035148  0128              CMPNE   R0, #1
  0803514A  07D1              BNE     loc_803515C  ; XREF OUT: 0x0803515C:loc_803515C
  0803514C  0120              MOVS    R0, #1
  0803514E  0090              STR     R0, [SP,#0x30+var_30]
  08035150  1B23              MOVS    R3, #0x1B
  08035152  9E22              MOVS    R2, #0x9E
  08035154  1021              MOVS    R1, #0x10
  08035156  0620              MOVS    R0, #6
  08035158  FAF746FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_803515C:
  ; XREF IN: 0x0803514A(Code_Near_Jump)
  0803515C  E07A              LDRB    R0, [R4,#(byte_20001076 - 0x2000106B)]  ; XREF OUT: 0x20001076:byte_20001076
  0803515E  0228              CMP     R0, #2
  08035160  1CBF              ITT NE
  08035162  A07A              LDRBNE  R0, [R4,#(byte_20001075 - 0x2000106B)]  ; XREF OUT: 0x20001075:byte_20001075
  08035164  0228              CMPNE   R0, #2
  08035166  07D1              BNE     loc_8035178  ; XREF OUT: 0x08035178:loc_8035178
  08035168  0120              MOVS    R0, #1
  0803516A  0090              STR     R0, [SP,#0x30+var_30]
  0803516C  1B23              MOVS    R3, #0x1B
  0803516E  9E22              MOVS    R2, #0x9E
  08035170  2C21              MOVS    R1, #0x2C ; ','
  08035172  0620              MOVS    R0, #6
  08035174  FAF738FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8035178:
  ; XREF IN: 0x08035166(Code_Near_Jump)
  08035178  E07A              LDRB    R0, [R4,#(byte_20001076 - 0x2000106B)]  ; XREF OUT: 0x20001076:byte_20001076
  0803517A  0328              CMP     R0, #3
  0803517C  1CBF              ITT NE
  0803517E  A07A              LDRBNE  R0, [R4,#(byte_20001075 - 0x2000106B)]  ; XREF OUT: 0x20001075:byte_20001075
  08035180  0328              CMPNE   R0, #3
  08035182  07D1              BNE     loc_8035194  ; XREF OUT: 0x08035194:loc_8035194
  08035184  0120              MOVS    R0, #1
  08035186  0090              STR     R0, [SP,#0x30+var_30]
  08035188  1B23              MOVS    R3, #0x1B
  0803518A  9E22              MOVS    R2, #0x9E
  0803518C  4821              MOVS    R1, #0x48 ; 'H'
  0803518E  0620              MOVS    R0, #6
  08035190  FAF72AFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8035194:
  ; XREF IN: 0x08035182(Code_Near_Jump)
  08035194  E07A              LDRB    R0, [R4,#(byte_20001076 - 0x2000106B)]  ; XREF OUT: 0x20001076:byte_20001076
  08035196  0428              CMP     R0, #4
  08035198  1CBF              ITT NE
  0803519A  A07A              LDRBNE  R0, [R4,#(byte_20001075 - 0x2000106B)]  ; XREF OUT: 0x20001075:byte_20001075
  0803519C  0428              CMPNE   R0, #4
  0803519E  07D1              BNE     loc_80351B0  ; XREF OUT: 0x080351B0:loc_80351B0
  080351A0  0120              MOVS    R0, #1
  080351A2  0090              STR     R0, [SP,#0x30+var_30]
  080351A4  1B23              MOVS    R3, #0x1B
  080351A6  9E22              MOVS    R2, #0x9E
  080351A8  6421              MOVS    R1, #0x64 ; 'd'
  080351AA  0620              MOVS    R0, #6
  080351AC  FAF71CFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80351B0:
  ; XREF IN: 0x0803519E(Code_Near_Jump)
  080351B0  E07A              LDRB    R0, [R4,#(byte_20001076 - 0x2000106B)]  ; XREF OUT: 0x20001076:byte_20001076
  080351B2  0528              CMP     R0, #5
  080351B4  0BD1              BNE     loc_80351CE  ; XREF OUT: 0x080351CE:loc_80351CE
  080351B6  0120              MOVS    R0, #1
  080351B8  0090              STR     R0, [SP,#0x30+var_30]
  080351BA  2323              MOVS    R3, #0x23 ; '#'
  080351BC  1922              MOVS    R2, #0x19
  080351BE  1121              MOVS    R1, #0x11
  080351C0  AD20              MOVS    R0, #0xAD
  080351C2  FAF711FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080351C6  2723              MOVS    R3, #0x27 ; '''
  080351C8  1D22              MOVS    R2, #0x1D
  080351CA  0F21              MOVS    R1, #0xF
  080351CC  1AE0              B       loc_8035204  ; XREF OUT: 0x08035204:loc_8035204
loc_80351CE:
  ; XREF IN: 0x080351B4(Code_Near_Jump)
  080351CE  0628              CMP     R0, #6
  080351D0  0BD1              BNE     loc_80351EA  ; XREF OUT: 0x080351EA:loc_80351EA
  080351D2  0120              MOVS    R0, #1
  080351D4  0090              STR     R0, [SP,#0x30+var_30]
  080351D6  2323              MOVS    R3, #0x23 ; '#'
  080351D8  1922              MOVS    R2, #0x19
  080351DA  3D21              MOVS    R1, #0x3D ; '='
  080351DC  AD20              MOVS    R0, #0xAD
  080351DE  FAF703FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080351E2  2723              MOVS    R3, #0x27 ; '''
  080351E4  1D22              MOVS    R2, #0x1D
  080351E6  3B21              MOVS    R1, #0x3B ; ';'
  080351E8  0CE0              B       loc_8035204  ; XREF OUT: 0x08035204:loc_8035204
loc_80351EA:
  ; XREF IN: 0x080351D0(Code_Near_Jump)
  080351EA  0728              CMP     R0, #7
  080351EC  0DD1              BNE     loc_803520A  ; XREF OUT: 0x0803520A:loc_803520A
  080351EE  0120              MOVS    R0, #1
  080351F0  0090              STR     R0, [SP,#0x30+var_30]
  080351F2  1323              MOVS    R3, #0x13
  080351F4  1922              MOVS    R2, #0x19
  080351F6  6B21              MOVS    R1, #0x6B ; 'k'
  080351F8  AD20              MOVS    R0, #0xAD
  080351FA  FAF7F5FC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080351FE  1723              MOVS    R3, #0x17
  08035200  1D22              MOVS    R2, #0x1D
  08035202  6921              MOVS    R1, #0x69 ; 'i'
loc_8035204:
  ; XREF IN: 0x080351CC(Code_Near_Jump), 0x080351E8(Code_Near_Jump)
  08035204  AB20              MOVS    R0, #0xAB
  08035206  F9F7FCFE          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_803520A:
  ; XREF IN: 0x080351EC(Code_Near_Jump)
  0803520A  07B0              ADD     SP, SP, #0x1C
  0803520C  F0BD              POP     {R4-R7,PC}
