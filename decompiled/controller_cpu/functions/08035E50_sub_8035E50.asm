; ============================================================================
; Function: sub_8035E50
; Address:  0x08035E50 - 0x08036142 (size=754 bytes, chunks=1)
; Callees (7):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x080401BC (sub_80401BC) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x0803BD58 (sub_803BD58) [Code_Near_Call]
;   -> 0x08040234 (sub_8040234) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; ============================================================================

sub_8035E50:
  ; XREF IN: 0x080407AC(Data_Offset)
  08035E50  F0B5              PUSH    {R4-R7,LR}
  08035E52  99B0              SUB     SP, SP, #0x64
  08035E54  02AA              ADD     R2, SP, #0x78+var_70
  08035E56  0021              MOVS    R1, #0
  08035E58  0DF10900          ADD.W   R0, SP, #0x78+var_6F
  08035E5C  0AF023FB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08035E60  4B4C              LDR     R4, =unk_20001044  ; XREF OUT: 0x08035F90:off_8035F90, 0x20001044:unk_20001044
  08035E62  04F22705          ADDW    R5, R4, #0x27 ; '''
  08035E66  6879              LDRB    R0, [R5,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  08035E68  2979              LDRB    R1, [R5,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  08035E6A  01EB0023          ADD.W   R3, R1, R0,LSL#8
  08035E6E  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08035E70  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08035E72  01EB0021          ADD.W   R1, R1, R0,LSL#8
  08035E76  6A78              LDRB    R2, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08035E78  94F82770          LDRB.W  R7, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08035E7C  9DF80800          LDRB.W  R0, [SP,#0x78+var_70]
  08035E80  DFF8386B          LDR.W   R6, =unk_80559A4  ; XREF OUT: 0x080369BC:off_80369BC, 0x080559A4:unk_80559A4
  08035E84  07EB022C          ADD.W   R12, R7, R2,LSL#8
  08035E88  4FF4827E          MOV.W   LR, #0x104
  08035E8C  1FFA8CFC          UXTH.W  R12, R12
  08035E90  F445              CMP     R12, LR
  08035E92  0FD3              BCC     loc_8035EB4  ; XREF OUT: 0x08035EB4:loc_8035EB4
  08035E94  42F26602          MOVW    R2, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08035E98  925D              LDRB    R2, [R2,R6]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08035E9A  0192              STR     R2, [SP,#0x78+var_74]
  08035E9C  89B2              UXTH    R1, R1
  08035E9E  0091              STR     R1, [SP,#0x78+var_78]
  08035EA0  9BB2              UXTH    R3, R3
  08035EA2  0122              MOVS    R2, #1
  08035EA4  9DF80910          LDRB.W  R1, [SP,#0x78+var_6F]
  08035EA8  42F26C07          MOVW    R7, #0x206C
  08035EAC  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08035EB0  3858              LDR     R0, [R7,R0]
  08035EB2  0EE0              B       loc_8035ED2  ; XREF OUT: 0x08035ED2:loc_8035ED2
loc_8035EB4:
  ; XREF IN: 0x08035E92(Code_Near_Jump)
  08035EB4  07EB0222          ADD.W   R2, R7, R2,LSL#8
  08035EB8  06EB4216          ADD.W   R6, R6, R2,LSL#5
  08035EBC  B279              LDRB    R2, [R6,#6]
  08035EBE  0192              STR     R2, [SP,#0x78+var_74]
  08035EC0  89B2              UXTH    R1, R1
  08035EC2  0091              STR     R1, [SP,#0x78+var_78]
  08035EC4  9BB2              UXTH    R3, R3
  08035EC6  0122              MOVS    R2, #1
  08035EC8  9DF80910          LDRB.W  R1, [SP,#0x78+var_6F]
  08035ECC  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08035ED0  C068              LDR     R0, [R0,#0xC]
loc_8035ED2:
  ; XREF IN: 0x08035EB2(Code_Near_Jump)
  08035ED2  0AF073F9          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08035ED6  5422              MOVS    R2, #0x54 ; 'T'
  08035ED8  2946              MOV     R1, R5
  08035EDA  04A8              ADD     R0, SP, #0x78+var_68
  08035EDC  FAF7D4FB          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08035EE0  0020              MOVS    R0, #0
  08035EE2  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  08035EE6  0F20              MOVS    R0, #0xF
  08035EE8  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  08035EEC  A520              MOVS    R0, #0xA5
  08035EEE  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  08035EF2  7120              MOVS    R0, #0x71 ; 'q'
  08035EF4  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  08035EF8  04AB              ADD     R3, SP, #0x78+var_68
  08035EFA  9DF80820          LDRB.W  R2, [SP,#0x78+var_70]
  08035EFE  0821              MOVS    R1, #8
  08035F00  03A8              ADD     R0, SP, #0x78+var_6C
  08035F02  05F029FF          BL      sub_803BD58  ; XREF OUT: 0x0803BD58:sub_803BD58
  08035F06  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08035F08  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08035F0A  01EB0021          ADD.W   R1, R1, R0,LSL#8
  08035F0E  89B2              UXTH    R1, R1
  08035F10  6879              LDRB    R0, [R5,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  08035F12  2A79              LDRB    R2, [R5,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  08035F14  02EB0020          ADD.W   R0, R2, R0,LSL#8
  08035F18  80B2              UXTH    R0, R0
  08035F1A  0AF08BF9          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  08035F1E  04F27905          ADDW    R5, R4, #0x79 ; 'y'
  08035F22  6878              LDRB    R0, [R5,#(byte_200010BE - 0x200010BD)]  ; XREF OUT: 0x200010BE:byte_200010BE
  08035F24  0128              CMP     R0, #1
  08035F26  1CBF              ITT NE
  08035F28  94F87900          LDRBNE.W R0, [R4,#(byte_200010BD - 0x20001044)]  ; XREF OUT: 0x200010BD:byte_200010BD
  08035F2C  0128              CMPNE   R0, #1
  08035F2E  07D1              BNE     loc_8035F40  ; XREF OUT: 0x08035F40:loc_8035F40
  08035F30  0120              MOVS    R0, #1
  08035F32  0090              STR     R0, [SP,#0x78+var_78]
  08035F34  1B23              MOVS    R3, #0x1B
  08035F36  9E22              MOVS    R2, #0x9E
  08035F38  1021              MOVS    R1, #0x10
  08035F3A  0620              MOVS    R0, #6
  08035F3C  F9F754FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8035F40:
  ; XREF IN: 0x08035F2E(Code_Near_Jump)
  08035F40  6878              LDRB    R0, [R5,#(byte_200010BE - 0x200010BD)]  ; XREF OUT: 0x200010BE:byte_200010BE
  08035F42  0228              CMP     R0, #2
  08035F44  1CBF              ITT NE
  08035F46  94F87900          LDRBNE.W R0, [R4,#(byte_200010BD - 0x20001044)]  ; XREF OUT: 0x200010BD:byte_200010BD
  08035F4A  0228              CMPNE   R0, #2
  08035F4C  07D1              BNE     loc_8035F5E  ; XREF OUT: 0x08035F5E:loc_8035F5E
  08035F4E  0120              MOVS    R0, #1
  08035F50  0090              STR     R0, [SP,#0x78+var_78]
  08035F52  1B23              MOVS    R3, #0x1B
  08035F54  9E22              MOVS    R2, #0x9E
  08035F56  2C21              MOVS    R1, #0x2C ; ','
  08035F58  0620              MOVS    R0, #6
  08035F5A  F9F745FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8035F5E:
  ; XREF IN: 0x08035F4C(Code_Near_Jump)
  08035F5E  6878              LDRB    R0, [R5,#(byte_200010BE - 0x200010BD)]  ; XREF OUT: 0x200010BE:byte_200010BE
  08035F60  0328              CMP     R0, #3
  08035F62  1CBF              ITT NE
  08035F64  94F87900          LDRBNE.W R0, [R4,#(byte_200010BD - 0x20001044)]  ; XREF OUT: 0x200010BD:byte_200010BD
  08035F68  0328              CMPNE   R0, #3
  08035F6A  07D1              BNE     loc_8035F7C  ; XREF OUT: 0x08035F7C:loc_8035F7C
  08035F6C  0120              MOVS    R0, #1
  08035F6E  0090              STR     R0, [SP,#0x78+var_78]
  08035F70  1B23              MOVS    R3, #0x1B
  08035F72  9E22              MOVS    R2, #0x9E
  08035F74  4821              MOVS    R1, #0x48 ; 'H'
  08035F76  0620              MOVS    R0, #6
  08035F78  F9F736FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8035F7C:
  ; XREF IN: 0x08035F6A(Code_Near_Jump)
  08035F7C  6878              LDRB    R0, [R5,#(byte_200010BE - 0x200010BD)]  ; XREF OUT: 0x200010BE:byte_200010BE
  08035F7E  0428              CMP     R0, #4
  08035F80  1CBF              ITT NE
  08035F82  94F87900          LDRBNE.W R0, [R4,#(byte_200010BD - 0x20001044)]  ; XREF OUT: 0x200010BD:byte_200010BD
  08035F86  0428              CMPNE   R0, #4
  08035F88  A3E0              B       loc_80360D2  ; XREF OUT: 0x080360D2:loc_80360D2
off_8035F8C:
  ; XREF IN: 0x080352A0(Data_Read), 0x0803540E(Data_Read), 0x0803577E(Data_Read)
  08035F8C  F4CE0408          DCD unk_804CEF4  ; XREF OUT: 0x0804CEF4:unk_804CEF4
off_8035F90:
  ; XREF IN: 0x08035378(Data_Read), 0x080356E8(Data_Read), 0x08035CB8(Data_Read), 0x08035E60(Data_Read)
  08035F90  44100020          DCD unk_20001044  ; XREF OUT: 0x20001044:unk_20001044
off_8035F94:
  ; XREF IN: 0x08035CC8(Data_Read)
  08035F94  A4590508          DCD unk_80559A4  ; XREF OUT: 0x080559A4:unk_80559A4
loc_8035F98:
  ; XREF IN: 0x080407B4(Data_Offset)
  08035F98  F0B5              PUSH    {R4-R7,LR}
  08035F9A  99B0              SUB     SP, SP, #0x64 ; 'd'
  08035F9C  02AA              ADD     R2, SP, #0xF0+var_E8
  08035F9E  0021              MOVS    R1, #0
  08035FA0  0DF10900          ADD.W   R0, SP, #0xF0+var_E7
  08035FA4  0AF07FFA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08035FA8  DFF8144A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080369C0:off_80369C0, 0x20001044:unk_20001044
  08035FAC  04F22705          ADDW    R5, R4, #0x27 ; '''
  08035FB0  6879              LDRB    R0, [R5,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  08035FB2  2979              LDRB    R1, [R5,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  08035FB4  01EB0023          ADD.W   R3, R1, R0,LSL#8
  08035FB8  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08035FBA  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08035FBC  01EB0021          ADD.W   R1, R1, R0,LSL#8
  08035FC0  6A78              LDRB    R2, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08035FC2  94F82770          LDRB.W  R7, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08035FC6  9DF80800          LDRB.W  R0, [SP,#0xF0+var_E8]
  08035FCA  DFF8F069          LDR.W   R6, =unk_80559A4  ; XREF OUT: 0x080369BC:off_80369BC, 0x080559A4:unk_80559A4
  08035FCE  07EB022C          ADD.W   R12, R7, R2,LSL#8
  08035FD2  4FF4827E          MOV.W   LR, #0x104
  08035FD6  1FFA8CFC          UXTH.W  R12, R12
  08035FDA  F445              CMP     R12, LR
  08035FDC  0FD3              BCC     loc_8035FFE  ; XREF OUT: 0x08035FFE:loc_8035FFE
  08035FDE  42F26602          MOVW    R2, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08035FE2  925D              LDRB    R2, [R2,R6]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08035FE4  0192              STR     R2, [SP,#0xF0+var_EC]
  08035FE6  89B2              UXTH    R1, R1
  08035FE8  0091              STR     R1, [SP,#0xF0+var_F0]
  08035FEA  9BB2              UXTH    R3, R3
  08035FEC  0122              MOVS    R2, #1
  08035FEE  9DF80910          LDRB.W  R1, [SP,#0xF0+var_E7]
  08035FF2  42F26C07          MOVW    R7, #0x206C
  08035FF6  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08035FFA  3858              LDR     R0, [R7,R0]
  08035FFC  0EE0              B       loc_803601C  ; XREF OUT: 0x0803601C:loc_803601C
loc_8035FFE:
  ; XREF IN: 0x08035FDC(Code_Near_Jump)
  08035FFE  07EB0222          ADD.W   R2, R7, R2,LSL#8
  08036002  06EB4216          ADD.W   R6, R6, R2,LSL#5
  08036006  B279              LDRB    R2, [R6,#6]
  08036008  0192              STR     R2, [SP,#0xF0+var_EC]
  0803600A  89B2              UXTH    R1, R1
  0803600C  0091              STR     R1, [SP,#0xF0+var_F0]
  0803600E  9BB2              UXTH    R3, R3
  08036010  0122              MOVS    R2, #1
  08036012  9DF80910          LDRB.W  R1, [SP,#0xF0+var_E7]
  08036016  06EBC000          ADD.W   R0, R6, R0,LSL#3
  0803601A  C068              LDR     R0, [R0,#0xC]
loc_803601C:
  ; XREF IN: 0x08035FFC(Code_Near_Jump)
  0803601C  0AF0CEF8          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08036020  5422              MOVS    R2, #0x54 ; 'T'
  08036022  2946              MOV     R1, R5
  08036024  04A8              ADD     R0, SP, #0xF0+var_E0
  08036026  FAF72FFB          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803602A  0020              MOVS    R0, #0
  0803602C  8DF80C00          STRB.W  R0, [SP,#0xF0+var_E4]
  08036030  0F20              MOVS    R0, #0xF
  08036032  8DF80D00          STRB.W  R0, [SP,#0xF0+var_E3]
  08036036  A520              MOVS    R0, #0xA5
  08036038  8DF80E00          STRB.W  R0, [SP,#0xF0+var_E2]
  0803603C  7120              MOVS    R0, #0x71 ; 'q'
  0803603E  8DF80F00          STRB.W  R0, [SP,#0xF0+var_E1]
  08036042  04AB              ADD     R3, SP, #0xF0+var_E0
  08036044  9DF80820          LDRB.W  R2, [SP,#0xF0+var_E8]
  08036048  0921              MOVS    R1, #9
  0803604A  03A8              ADD     R0, SP, #0xF0+var_E4
  0803604C  05F084FE          BL      sub_803BD58  ; XREF OUT: 0x0803BD58:sub_803BD58
  08036050  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08036052  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08036054  01EB0021          ADD.W   R1, R1, R0,LSL#8
  08036058  89B2              UXTH    R1, R1
  0803605A  6879              LDRB    R0, [R5,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  0803605C  2A79              LDRB    R2, [R5,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  0803605E  02EB0020          ADD.W   R0, R2, R0,LSL#8
  08036062  80B2              UXTH    R0, R0
  08036064  0AF0E6F8          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  08036068  04F27905          ADDW    R5, R4, #0x79 ; 'y'
  0803606C  6878              LDRB    R0, [R5,#(byte_200010BE - 0x200010BD)]  ; XREF OUT: 0x200010BE:byte_200010BE
  0803606E  0128              CMP     R0, #1
  08036070  1CBF              ITT NE
  08036072  94F87900          LDRBNE.W R0, [R4,#(byte_200010BD - 0x20001044)]  ; XREF OUT: 0x200010BD:byte_200010BD
  08036076  0128              CMPNE   R0, #1
  08036078  07D1              BNE     loc_803608A  ; XREF OUT: 0x0803608A:loc_803608A
  0803607A  0120              MOVS    R0, #1
  0803607C  0090              STR     R0, [SP,#0xF0+var_F0]
  0803607E  1B23              MOVS    R3, #0x1B
  08036080  9E22              MOVS    R2, #0x9E
  08036082  1021              MOVS    R1, #0x10
  08036084  0620              MOVS    R0, #6
  08036086  F9F7AFFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_803608A:
  ; XREF IN: 0x08036078(Code_Near_Jump)
  0803608A  6878              LDRB    R0, [R5,#(byte_200010BE - 0x200010BD)]  ; XREF OUT: 0x200010BE:byte_200010BE
  0803608C  0228              CMP     R0, #2
  0803608E  1CBF              ITT NE
  08036090  94F87900          LDRBNE.W R0, [R4,#(byte_200010BD - 0x20001044)]  ; XREF OUT: 0x200010BD:byte_200010BD
  08036094  0228              CMPNE   R0, #2
  08036096  07D1              BNE     loc_80360A8  ; XREF OUT: 0x080360A8:loc_80360A8
  08036098  0120              MOVS    R0, #1
  0803609A  0090              STR     R0, [SP,#0xF0+var_F0]
  0803609C  1B23              MOVS    R3, #0x1B
  0803609E  9E22              MOVS    R2, #0x9E
  080360A0  2C21              MOVS    R1, #0x2C ; ','
  080360A2  0620              MOVS    R0, #6
  080360A4  F9F7A0FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80360A8:
  ; XREF IN: 0x08036096(Code_Near_Jump)
  080360A8  6878              LDRB    R0, [R5,#(byte_200010BE - 0x200010BD)]  ; XREF OUT: 0x200010BE:byte_200010BE
  080360AA  0328              CMP     R0, #3
  080360AC  1CBF              ITT NE
  080360AE  94F87900          LDRBNE.W R0, [R4,#(byte_200010BD - 0x20001044)]  ; XREF OUT: 0x200010BD:byte_200010BD
  080360B2  0328              CMPNE   R0, #3
  080360B4  07D1              BNE     loc_80360C6  ; XREF OUT: 0x080360C6:loc_80360C6
  080360B6  0120              MOVS    R0, #1
  080360B8  0090              STR     R0, [SP,#0xF0+var_F0]
  080360BA  1B23              MOVS    R3, #0x1B
  080360BC  9E22              MOVS    R2, #0x9E
  080360BE  4821              MOVS    R1, #0x48 ; 'H'
  080360C0  0620              MOVS    R0, #6
  080360C2  F9F791FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80360C6:
  ; XREF IN: 0x080360B4(Code_Near_Jump)
  080360C6  6878              LDRB    R0, [R5,#(byte_200010BE - 0x200010BD)]  ; XREF OUT: 0x200010BE:byte_200010BE
  080360C8  0428              CMP     R0, #4
  080360CA  1CBF              ITT NE
  080360CC  94F87900          LDRBNE.W R0, [R4,#(byte_200010BD - 0x20001044)]  ; XREF OUT: 0x200010BD:byte_200010BD
  080360D0  0428              CMPNE   R0, #4
loc_80360D2:
  ; XREF IN: 0x08035F88(Code_Near_Jump)
  080360D2  07D1              BNE     loc_80360E4  ; XREF OUT: 0x080360E4:loc_80360E4
  080360D4  0120              MOVS    R0, #1
  080360D6  0090              STR     R0, [SP,#0x78+var_78]
  080360D8  1B23              MOVS    R3, #0x1B
  080360DA  9E22              MOVS    R2, #0x9E
  080360DC  6421              MOVS    R1, #0x64 ; 'd'
  080360DE  0620              MOVS    R0, #6
  080360E0  F9F782FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80360E4:
  ; XREF IN: 0x080360D2(Code_Near_Jump)
  080360E4  6878              LDRB    R0, [R5,#(byte_200010BE - 0x200010BD)]  ; XREF OUT: 0x200010BE:byte_200010BE
  080360E6  0528              CMP     R0, #5
  080360E8  0BD1              BNE     loc_8036102  ; XREF OUT: 0x08036102:loc_8036102
  080360EA  0120              MOVS    R0, #1
  080360EC  0090              STR     R0, [SP,#0x78+var_78]
  080360EE  2323              MOVS    R3, #0x23 ; '#'
  080360F0  1922              MOVS    R2, #0x19
  080360F2  1121              MOVS    R1, #0x11
  080360F4  AD20              MOVS    R0, #0xAD
  080360F6  F9F777FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080360FA  2723              MOVS    R3, #0x27 ; '''
  080360FC  1D22              MOVS    R2, #0x1D
  080360FE  0F21              MOVS    R1, #0xF
  08036100  1AE0              B       loc_8036138  ; XREF OUT: 0x08036138:loc_8036138
loc_8036102:
  ; XREF IN: 0x080360E8(Code_Near_Jump)
  08036102  0628              CMP     R0, #6
  08036104  0BD1              BNE     loc_803611E  ; XREF OUT: 0x0803611E:loc_803611E
  08036106  0120              MOVS    R0, #1
  08036108  0090              STR     R0, [SP,#0x78+var_78]
  0803610A  2323              MOVS    R3, #0x23 ; '#'
  0803610C  1922              MOVS    R2, #0x19
  0803610E  3D21              MOVS    R1, #0x3D ; '='
  08036110  AD20              MOVS    R0, #0xAD
  08036112  F9F769FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08036116  2723              MOVS    R3, #0x27 ; '''
  08036118  1D22              MOVS    R2, #0x1D
  0803611A  3B21              MOVS    R1, #0x3B ; ';'
  0803611C  0CE0              B       loc_8036138  ; XREF OUT: 0x08036138:loc_8036138
loc_803611E:
  ; XREF IN: 0x08036104(Code_Near_Jump)
  0803611E  0728              CMP     R0, #7
  08036120  0DD1              BNE     loc_803613E  ; XREF OUT: 0x0803613E:loc_803613E
  08036122  0120              MOVS    R0, #1
  08036124  0090              STR     R0, [SP,#0x78+var_78]
  08036126  1323              MOVS    R3, #0x13
  08036128  1922              MOVS    R2, #0x19
  0803612A  6B21              MOVS    R1, #0x6B ; 'k'
  0803612C  AD20              MOVS    R0, #0xAD
  0803612E  F9F75BFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08036132  1723              MOVS    R3, #0x17
  08036134  1D22              MOVS    R2, #0x1D
  08036136  6921              MOVS    R1, #0x69 ; 'i'
loc_8036138:
  ; XREF IN: 0x08036100(Code_Near_Jump), 0x0803611C(Code_Near_Jump)
  08036138  AB20              MOVS    R0, #0xAB
  0803613A  F8F762FF          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_803613E:
  ; XREF IN: 0x08036120(Code_Near_Jump)
  0803613E  19B0              ADD     SP, SP, #0x64 ; 'd'
  08036140  F0BD              POP     {R4-R7,PC}
