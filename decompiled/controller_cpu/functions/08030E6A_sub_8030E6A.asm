; ============================================================================
; Function: sub_8030E6A
; Address:  0x08030E6A - 0x08031054 (size=490 bytes, chunks=1)
; Callers (2):
;   <- 0x08064806 (sub_80647F6) [Code_Near_Jump]
;   <- 0x08066B4E (sub_8066AB6) [Code_Near_Call]
; Callees (17):
;   -> 0x08031154 (sub_8031154) [Code_Near_Call]
;   -> 0x080314EE (sub_80314EE) [Code_Near_Call]
;   -> 0x08031584 (sub_8031584) [Code_Near_Call]
;   -> 0x080315E4 (sub_80315E4) [Code_Near_Call]
;   -> 0x08031B00 (sub_8031B00) [Code_Near_Call]
;   -> 0x080323AC (sub_80323AC) [Code_Near_Call]
;   -> 0x08031DD8 (sub_8031DD8) [Code_Near_Call]
;   -> 0x08032526 (sub_8032526) [Code_Near_Call]
;   -> 0x0803264A (sub_803264A) [Code_Near_Call]
;   -> 0x08031182 (sub_8031182) [Code_Near_Call]
;   -> 0x08032960 (sub_8032960) [Code_Near_Call]
;   -> 0x08032DC8 (sub_8032DC8) [Code_Near_Call]
;   -> 0x08032E48 (sub_8032E48) [Code_Near_Call]
;   -> 0x08032E74 (sub_8032E74) [Code_Near_Call]
;   -> 0x08032FE4 (sub_8032FE4) [Code_Near_Call]
;   -> 0x08032EE8 (sub_8032EE8) [Code_Near_Call]
;   -> 0x08032E5E (sub_8032E5E) [Code_Near_Call]
; Strings referenced (1):
;   0x08031098: 'SX3393 V0.50-000'
; ============================================================================

sub_8030E6A:
  ; XREF IN: 0x08064806(Code_Near_Jump), 0x08066B4E(Code_Near_Call)
  08030E6A  2DE9F04F          PUSH.W  {R4-R11,LR}
  08030E6E  91B0              SUB     SP, SP, #0x44
  08030E70  0600              MOVS    R6, R0
  08030E72  08A8              ADD     R0, SP, #0x68+var_48
  08030E74  0FF23421          ADR.W   R1, unk_80310AC  ; XREF OUT: 0x080310AC:unk_80310AC
  08030E78  B1E8BC51          LDM.W   R1!, {R2-R5,R7,R8,R12,LR}  ; XREF OUT: 0x080310AC:unk_80310AC
  08030E7C  A0E8BC51          STM.W   R0!, {R2-R5,R7,R8,R12,LR}
  08030E80  05D1              BNE     loc_8030E8E  ; XREF OUT: 0x08030E8E:loc_8030E8E
  08030E82  8020              MOVS    R0, #0x80
  08030E84  00F066F9          BL      sub_8031154  ; XREF OUT: 0x08031154:sub_8031154
  08030E88  8020              MOVS    R0, #0x80
  08030E8A  00F030FB          BL      sub_80314EE  ; XREF OUT: 0x080314EE:sub_80314EE
loc_8030E8E:
  ; XREF IN: 0x08030E80(Code_Near_Jump)
  08030E8E  7F4F              LDR     R7, =byte_20001FBD  ; XREF OUT: 0x0803108C:off_803108C, 0x20001FBD:byte_20001FBD
  08030E90  0020              MOVS    R0, #0
  08030E92  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001FBD:byte_20001FBD
  08030E94  7E4C              LDR     R4, =byte_20001FB4  ; XREF OUT: 0x08031090:off_8031090, 0x20001FB4:byte_20001FB4
  08030E96  0120              MOVS    R0, #1
  08030E98  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001FB4:byte_20001FB4
  08030E9A  0A20              MOVS    R0, #0xA
  08030E9C  00F072FB          BL      sub_8031584  ; XREF OUT: 0x08031584:sub_8031584
  08030EA0  DFF8F081          LDR.W   R8, =byte_200017B4  ; XREF OUT: 0x08031094:off_8031094, 0x200017B4:byte_200017B4
  08030EA4  DFF8BC91          LDR.W   R9, =byte_20001F94  ; XREF OUT: 0x08031064:off_8031064, 0x20001F94:byte_20001F94
  08030EA8  0DF1200A          ADD.W   R10, SP, #0x68+var_48
  08030EAC  00AD              ADD     R5, SP, #0x68+var_68
  08030EAE  14E0              B       loc_8030EDA  ; XREF OUT: 0x08030EDA:loc_8030EDA
loc_8030EB0:
  ; XREF IN: 0x08030EE6(Code_Near_Jump), 0x08030F00(Code_Near_Jump), 0x08030F0E(Code_Near_Jump)
  08030EB0  8EB1              CBZ     R6, loc_8030ED6  ; XREF OUT: 0x08030ED6:loc_8030ED6
  08030EB2  98F80000          LDRB.W  R0, [R8]  ; XREF OUT: 0x200017B4:byte_200017B4
  08030EB6  60B3              CBZ     R0, loc_8030F12  ; XREF OUT: 0x08030F12:loc_8030F12
  08030EB8  0120              MOVS    R0, #1
  08030EBA  00F093FB          BL      sub_80315E4  ; XREF OUT: 0x080315E4:sub_80315E4
  08030EBE  00F01FFE          BL      sub_8031B00  ; XREF OUT: 0x08031B00:sub_8031B00
  08030EC2  01F073FA          BL      sub_80323AC  ; XREF OUT: 0x080323AC:sub_80323AC
  08030EC6  00F087FF          BL      sub_8031DD8  ; XREF OUT: 0x08031DD8:sub_8031DD8
  08030ECA  01F02CFB          BL      sub_8032526  ; XREF OUT: 0x08032526:sub_8032526
  08030ECE  01F0BCFB          BL      sub_803264A  ; XREF OUT: 0x0803264A:sub_803264A
  08030ED2  00F056F9          BL      sub_8031182  ; XREF OUT: 0x08031182:sub_8031182
loc_8030ED6:
  ; XREF IN: 0x08030EB0(Code_Near_Jump)
  08030ED6  01F043FD          BL      sub_8032960  ; XREF OUT: 0x08032960:sub_8032960
loc_8030EDA:
  ; XREF IN: 0x08030EAE(Code_Near_Jump), 0x08030F46(Code_Near_Jump), 0x08030F5A(Code_Near_Jump)
  08030EDA  0120              MOVS    R0, #1
  08030EDC  01F074FF          BL      sub_8032DC8  ; XREF OUT: 0x08032DC8:sub_8032DC8
  08030EE0  99F80000          LDRB.W  R0, [R9]  ; XREF OUT: 0x20001F94:byte_20001F94
  08030EE4  C007              LSLS    R0, R0, #0x1F
  08030EE6  E3D5              BPL     loc_8030EB0  ; XREF OUT: 0x08030EB0:loc_8030EB0
  08030EE8  3978              LDRB    R1, [R7]  ; XREF OUT: 0x20001FBD:byte_20001FBD
  08030EEA  5B48              LDR     R0, =byte_20001F6C  ; XREF OUT: 0x08031058:off_8031058, 0x20001F6C:byte_20001F6C
  08030EEC  4288              LDRH    R2, [R0,#(word_20001F6E - 0x20001F6C)]  ; XREF OUT: 0x20001F6E:word_20001F6E
  08030EEE  3AF83130          LDRH.W  R3, [R10,R1,LSL#3]
  08030EF2  9A42              CMP     R2, R3
  08030EF4  21BF              ITTTT CS
  08030EF6  08AB              ADDCS   R3, SP, #0x68+var_48
  08030EF8  03EBC101          ADDCS.W R1, R3, R1,LSL#3
  08030EFC  4B88              LDRHCS  R3, [R1,#2]
  08030EFE  9342              CMPCS   R3, R2
  08030F00  D6D3              BCC     loc_8030EB0  ; XREF OUT: 0x08030EB0:loc_8030EB0
  08030F02  8088              LDRH    R0, [R0,#(word_20001F70 - 0x20001F6C)]  ; XREF OUT: 0x20001F70:word_20001F70
  08030F04  8A88              LDRH    R2, [R1,#4]
  08030F06  9042              CMP     R0, R2
  08030F08  24BF              ITT CS
  08030F0A  C988              LDRHCS  R1, [R1,#6]
  08030F0C  8142              CMPCS   R1, R0
  08030F0E  CFD3              BCC     loc_8030EB0  ; XREF OUT: 0x08030EB0:loc_8030EB0
  08030F10  16B1              CBZ     R6, loc_8030F18  ; XREF OUT: 0x08030F18:loc_8030F18
loc_8030F12:
  ; XREF IN: 0x08030EB6(Code_Near_Jump)
  08030F12  98F80000          LDRB.W  R0, [R8]  ; XREF OUT: 0x200017B4:byte_200017B4
  08030F16  10B3              CBZ     R0, loc_8030F5E  ; XREF OUT: 0x08030F5E:loc_8030F5E
loc_8030F18:
  ; XREF IN: 0x08030F10(Code_Near_Jump)
  08030F18  3978              LDRB    R1, [R7]  ; XREF OUT: 0x20001FBD:byte_20001FBD
  08030F1A  4F48              LDR     R0, =byte_20001F6C  ; XREF OUT: 0x08031058:off_8031058, 0x20001F6C:byte_20001F6C
  08030F1C  4288              LDRH    R2, [R0,#(word_20001F6E - 0x20001F6C)]  ; XREF OUT: 0x20001F6E:word_20001F6E
  08030F1E  25F82120          STRH.W  R2, [R5,R1,LSL#2]
  08030F22  00AA              ADD     R2, SP, #0x68+var_68
  08030F24  02EB8102          ADD.W   R2, R2, R1,LSL#2
  08030F28  8088              LDRH    R0, [R0,#(word_20001F70 - 0x20001F6C)]  ; XREF OUT: 0x20001F70:word_20001F70
  08030F2A  5080              STRH    R0, [R2,#2]
  08030F2C  481C              ADDS    R0, R1, #1
  08030F2E  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001FBD:byte_20001FBD
  08030F30  C0B2              UXTB    R0, R0
  08030F32  0428              CMP     R0, #4
  08030F34  12D0              BEQ     loc_8030F5C  ; XREF OUT: 0x08030F5C:loc_8030F5C
  08030F36  0120              MOVS    R0, #1
  08030F38  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001FB4:byte_20001FB4
  08030F3A  0A20              MOVS    R0, #0xA
  08030F3C  00F022FB          BL      sub_8031584  ; XREF OUT: 0x08031584:sub_8031584
  08030F40  99F80000          LDRB.W  R0, [R9]  ; XREF OUT: 0x20001F94:byte_20001F94
  08030F44  C007              LSLS    R0, R0, #0x1F
  08030F46  C8D5              BPL     loc_8030EDA  ; XREF OUT: 0x08030EDA:loc_8030EDA
loc_8030F48:
  ; XREF IN: 0x08030F58(Code_Near_Jump)
  08030F48  01F00AFD          BL      sub_8032960  ; XREF OUT: 0x08032960:sub_8032960
  08030F4C  0120              MOVS    R0, #1
  08030F4E  01F03BFF          BL      sub_8032DC8  ; XREF OUT: 0x08032DC8:sub_8032DC8
  08030F52  99F80000          LDRB.W  R0, [R9]  ; XREF OUT: 0x20001F94:byte_20001F94
  08030F56  C007              LSLS    R0, R0, #0x1F
  08030F58  F6D4              BMI     loc_8030F48  ; XREF OUT: 0x08030F48:loc_8030F48
  08030F5A  BEE7              B       loc_8030EDA  ; XREF OUT: 0x08030EDA:loc_8030EDA
loc_8030F5C:
  ; XREF IN: 0x08030F34(Code_Near_Jump)
  08030F5C  1EB1              CBZ     R6, loc_8030F66  ; XREF OUT: 0x08030F66:loc_8030F66
loc_8030F5E:
  ; XREF IN: 0x08030F16(Code_Near_Jump)
  08030F5E  4046              MOV     R0, R8
  08030F60  0078              LDRB    R0, [R0]  ; XREF OUT: 0x200017B4:byte_200017B4
  08030F62  0028              CMP     R0, #0
  08030F64  69D0              BEQ     loc_803103A  ; XREF OUT: 0x0803103A:loc_803103A
loc_8030F66:
  ; XREF IN: 0x08030F5C(Code_Near_Jump)
  08030F66  4248              LDR     R0, =word_20001F98  ; XREF OUT: 0x08031070:off_8031070, 0x20001F98:word_20001F98
  08030F68  2989              LDRH    R1, [R5,#8]
  08030F6A  0180              STRH    R1, [R0]  ; XREF OUT: 0x20001F98:word_20001F98
  08030F6C  BDF80010          LDRH.W  R1, [SP,#0x68+var_68]
  08030F70  4180              STRH    R1, [R0,#(word_20001F9A - 0x20001F98)]  ; XREF OUT: 0x20001F9A:word_20001F9A
  08030F72  4048              LDR     R0, =word_20001F9C  ; XREF OUT: 0x08031074:off_8031074, 0x20001F9C:word_20001F9C
  08030F74  A989              LDRH    R1, [R5,#0xC]
  08030F76  0180              STRH    R1, [R0]  ; XREF OUT: 0x20001F9C:word_20001F9C
  08030F78  AE88              LDRH    R6, [R5,#4]
  08030F7A  4680              STRH    R6, [R0,#(word_20001F9E - 0x20001F9C)]  ; XREF OUT: 0x20001F9E:word_20001F9E
  08030F7C  EF89              LDRH    R7, [R5,#0xE]
  08030F7E  3A48              LDR     R0, =word_20001FA4  ; XREF OUT: 0x08031068:off_8031068, 0x20001FA4:word_20001FA4
  08030F80  0780              STRH    R7, [R0]  ; XREF OUT: 0x20001FA4:word_20001FA4
  08030F82  B5F80A80          LDRH.W  R8, [R5,#0xA]
  08030F86  A0F80280          STRH.W  R8, [R0,#(word_20001FA6 - 0x20001FA4)]  ; XREF OUT: 0x20001FA6:word_20001FA6
  08030F8A  B5F80690          LDRH.W  R9, [R5,#6]
  08030F8E  3748              LDR     R0, =word_20001FA0  ; XREF OUT: 0x0803106C:off_803106C, 0x20001FA0:word_20001FA0
  08030F90  A0F80090          STRH.W  R9, [R0]  ; XREF OUT: 0x20001FA0:word_20001FA0
  08030F94  B5F802A0          LDRH.W  R10, [R5,#2]
  08030F98  A0F802A0          STRH.W  R10, [R0,#(word_20001FA2 - 0x20001FA0)]  ; XREF OUT: 0x20001FA2:word_20001FA2
  08030F9C  0FF2F800          ADR.W   R0, aSx3393V050000; "SX3393 V0.50-000"  ; XREF OUT: 0x08031098:aSx3393V050000
  08030FA0  04A9              ADD     R1, SP, #0x68+var_58
  08030FA2  B0E80C50          LDM.W   R0!, {R2,R3,R12,LR}; "SX3393 V0.50-000"  ; XREF OUT: 0x08031098:aSx3393V050000
  08030FA6  A1E80C50          STM.W   R1!, {R2,R3,R12,LR}
  08030FAA  01F04DFF          BL      sub_8032E48  ; XREF OUT: 0x08032E48:sub_8032E48
  08030FAE  DFF8D8B0          LDR.W   R11, =word_80BF800  ; XREF OUT: 0x08031088:off_8031088, 0x080BF800:word_80BF800
  08030FB2  5846              MOV     R0, R11
  08030FB4  01F05EFF          BL      sub_8032E74  ; XREF OUT: 0x08032E74:sub_8032E74
  08030FB8  BDF80010          LDRH.W  R1, [SP,#0x68+var_68]
  08030FBC  5846              MOV     R0, R11
  08030FBE  02F011F8          BL      sub_8032FE4  ; XREF OUT: 0x08032FE4:sub_8032FE4
  08030FC2  0BF1020B          ADD.W   R11, R11, #2
  08030FC6  5146              MOV     R1, R10
  08030FC8  5846              MOV     R0, R11
  08030FCA  02F00BF8          BL      sub_8032FE4  ; XREF OUT: 0x08032FE4:sub_8032FE4
  08030FCE  0BF1020A          ADD.W   R10, R11, #2
  08030FD2  3146              MOV     R1, R6
  08030FD4  5046              MOV     R0, R10
  08030FD6  02F005F8          BL      sub_8032FE4  ; XREF OUT: 0x08032FE4:sub_8032FE4
  08030FDA  0AF10206          ADD.W   R6, R10, #2
  08030FDE  4946              MOV     R1, R9
  08030FE0  3046              MOV     R0, R6
  08030FE2  01F0FFFF          BL      sub_8032FE4  ; XREF OUT: 0x08032FE4:sub_8032FE4
  08030FE6  B61C              ADDS    R6, R6, #2
  08030FE8  2989              LDRH    R1, [R5,#8]
  08030FEA  3046              MOV     R0, R6
  08030FEC  01F0FAFF          BL      sub_8032FE4  ; XREF OUT: 0x08032FE4:sub_8032FE4
  08030FF0  B61C              ADDS    R6, R6, #2
  08030FF2  4146              MOV     R1, R8
  08030FF4  3046              MOV     R0, R6
  08030FF6  01F0F5FF          BL      sub_8032FE4  ; XREF OUT: 0x08032FE4:sub_8032FE4
  08030FFA  B61C              ADDS    R6, R6, #2
  08030FFC  A989              LDRH    R1, [R5,#0xC]
  08030FFE  3046              MOV     R0, R6
  08031000  01F0F0FF          BL      sub_8032FE4  ; XREF OUT: 0x08032FE4:sub_8032FE4
  08031004  B51C              ADDS    R5, R6, #2
  08031006  3946              MOV     R1, R7
  08031008  2846              MOV     R0, R5
  0803100A  01F0EBFF          BL      sub_8032FE4  ; XREF OUT: 0x08032FE4:sub_8032FE4
  0803100E  AD1C              ADDS    R5, R5, #2
  08031010  0499              LDR     R1, [SP,#0x68+var_58]
  08031012  2846              MOV     R0, R5
  08031014  01F068FF          BL      sub_8032EE8  ; XREF OUT: 0x08032EE8:sub_8032EE8
  08031018  2D1D              ADDS    R5, R5, #4
  0803101A  04AE              ADD     R6, SP, #0x68+var_58
  0803101C  7168              LDR     R1, [R6,#4]
  0803101E  2846              MOV     R0, R5
  08031020  01F062FF          BL      sub_8032EE8  ; XREF OUT: 0x08032EE8:sub_8032EE8
  08031024  2D1D              ADDS    R5, R5, #4
  08031026  B168              LDR     R1, [R6,#8]
  08031028  2846              MOV     R0, R5
  0803102A  01F05DFF          BL      sub_8032EE8  ; XREF OUT: 0x08032EE8:sub_8032EE8
  0803102E  F168              LDR     R1, [R6,#0xC]
  08031030  281D              ADDS    R0, R5, #4
  08031032  01F059FF          BL      sub_8032EE8  ; XREF OUT: 0x08032EE8:sub_8032EE8
  08031036  01F012FF          BL      sub_8032E5E  ; XREF OUT: 0x08032E5E:sub_8032E5E
loc_803103A:
  ; XREF IN: 0x08030F64(Code_Near_Jump)
  0803103A  1148              LDR     R0, =byte_20001E24  ; XREF OUT: 0x08031080:off_8031080, 0x20001E24:byte_20001E24
  0803103C  0021              MOVS    R1, #0
  0803103E  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001E24:byte_20001E24
  08031040  1448              LDR     R0, =byte_200017B4  ; XREF OUT: 0x08031094:off_8031094, 0x200017B4:byte_200017B4
  08031042  0170              STRB    R1, [R0]  ; XREF OUT: 0x200017B4:byte_200017B4
  08031044  0120              MOVS    R0, #1
  08031046  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001FB4:byte_20001FB4
  08031048  0A20              MOVS    R0, #0xA
  0803104A  00F09BFA          BL      sub_8031584  ; XREF OUT: 0x08031584:sub_8031584
  0803104E  11B0              ADD     SP, SP, #0x44 ; 'D'
  08031050  BDE8F08F          POP.W   {R4-R11,PC}
