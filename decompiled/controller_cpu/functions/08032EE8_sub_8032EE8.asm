; ============================================================================
; Function: sub_8032EE8
; Address:  0x08032EE8 - 0x08032FE4 (size=252 bytes, chunks=1)
; Callers (4):
;   <- 0x08031014 (sub_8030E6A) [Code_Near_Call]
;   <- 0x08031020 (sub_8030E6A) [Code_Near_Call]
;   <- 0x0803102A (sub_8030E6A) [Code_Near_Call]
;   <- 0x08031032 (sub_8030E6A) [Code_Near_Call]
; Callees (3):
;   -> 0x080330CC (sub_80330CC) [Code_Near_Call]
;   -> 0x080330B0 (sub_80330B0) [Code_Near_Call]
;   -> 0x080330EC (sub_80330EC) [Code_Near_Call]
; ============================================================================

sub_8032EE8:
  ; XREF IN: 0x08031014(Code_Near_Call), 0x08031020(Code_Near_Call), 0x0803102A(Code_Near_Call), 0x08031032(Code_Near_Call)
  08032EE8  F8B5              PUSH    {R3-R7,LR}
  08032EEA  0546              MOV     R5, R0
  08032EEC  0C46              MOV     R4, R1
  08032EEE  0020              MOVS    R0, #0
  08032EF0  0090              STR     R0, [SP,#0x18+var_18]
  08032EF2  DFF8A801          LDR.W   R0, =0x807FFFD  ; XREF OUT: 0x0803309C:dword_803309C
  08032EF6  8542              CMP     R5, R0
  08032EF8  21D2              BCS     loc_8032F3E  ; XREF OUT: 0x08032F3E:loc_8032F3E
  08032EFA  4FF40050          MOV.W   R0, #0x2000
  08032EFE  00F0E5F8          BL      sub_80330CC  ; XREF OUT: 0x080330CC:sub_80330CC
  08032F02  0428              CMP     R0, #4
  08032F04  6DD1              BNE     locret_8032FE2  ; XREF OUT: 0x08032FE2:locret_8032FE2
  08032F06  DFF88C61          LDR.W   R6, =FLASH_CR  ; XREF OUT: 0x08033094:off_8033094, 0x40022010:FLASH_CR
  08032F0A  3068              LDR     R0, [R6]  ; XREF OUT: 0x40022010:FLASH_CR
  08032F0C  40F00100          ORR.W   R0, R0, #1
  08032F10  3060              STR     R0, [R6]  ; XREF OUT: 0x40022010:FLASH_CR
  08032F12  2C80              STRH    R4, [R5]
  08032F14  4FF40050          MOV.W   R0, #0x2000
  08032F18  00F0CAF8          BL      sub_80330B0  ; XREF OUT: 0x080330B0:sub_80330B0
  08032F1C  41F6FE77          MOVW    R7, #0x1FFE
  08032F20  0428              CMP     R0, #4
  08032F22  08D1              BNE     loc_8032F36  ; XREF OUT: 0x08032F36:loc_8032F36
  08032F24  A81C              ADDS    R0, R5, #2
  08032F26  0090              STR     R0, [SP,#0x18+var_18]
  08032F28  200C              LSRS    R0, R4, #0x10
  08032F2A  0099              LDR     R1, [SP,#0x18+var_18]
  08032F2C  0880              STRH    R0, [R1]
  08032F2E  4FF40050          MOV.W   R0, #0x2000
  08032F32  00F0BDF8          BL      sub_80330B0  ; XREF OUT: 0x080330B0:sub_80330B0
loc_8032F36:
  ; XREF IN: 0x08032F22(Code_Near_Jump)
  08032F36  3168              LDR     R1, [R6]  ; XREF OUT: 0x40022010:FLASH_CR
  08032F38  3940              ANDS    R1, R7
  08032F3A  3160              STR     R1, [R6]  ; XREF OUT: 0x40022010:FLASH_CR
  08032F3C  F2BD              POP     {R1,R4-R7,PC}
loc_8032F3E:
  ; XREF IN: 0x08032EF8(Code_Near_Jump)
  08032F3E  DFF86001          LDR.W   R0, =word_807FFFE  ; XREF OUT: 0x080330A0:off_80330A0, 0x0807FFFE:word_807FFFE
  08032F42  8542              CMP     R5, R0
  08032F44  2CD1              BNE     loc_8032FA0  ; XREF OUT: 0x08032FA0:loc_8032FA0
  08032F46  41F6FE77          MOVW    R7, #0x1FFE
  08032F4A  DFF84861          LDR.W   R6, =FLASH_CR  ; XREF OUT: 0x08033094:off_8033094, 0x40022010:FLASH_CR
  08032F4E  4FF40050          MOV.W   R0, #0x2000
  08032F52  00F0BBF8          BL      sub_80330CC  ; XREF OUT: 0x080330CC:sub_80330CC
  08032F56  0428              CMP     R0, #4
  08032F58  3068              LDR     R0, [R6]  ; XREF OUT: 0x40022010:FLASH_CR
  08032F5A  0AD1              BNE     loc_8032F72  ; XREF OUT: 0x08032F72:loc_8032F72
  08032F5C  40F00100          ORR.W   R0, R0, #1
  08032F60  3060              STR     R0, [R6]  ; XREF OUT: 0x40022010:FLASH_CR
  08032F62  DFF83C01          LDR.W   R0, =word_807FFFE  ; XREF OUT: 0x080330A0:off_80330A0, 0x0807FFFE:word_807FFFE
  08032F66  0480              STRH    R4, [R0]  ; XREF OUT: 0x0807FFFE:word_807FFFE
  08032F68  4FF40050          MOV.W   R0, #0x2000
  08032F6C  00F0AEF8          BL      sub_80330CC  ; XREF OUT: 0x080330CC:sub_80330CC
  08032F70  3068              LDR     R0, [R6]  ; XREF OUT: 0x40022010:FLASH_CR
loc_8032F72:
  ; XREF IN: 0x08032F5A(Code_Near_Jump)
  08032F72  3840              ANDS    R0, R7
  08032F74  3060              STR     R0, [R6]  ; XREF OUT: 0x40022010:FLASH_CR
  08032F76  4FF40050          MOV.W   R0, #0x2000
  08032F7A  00F0B7F8          BL      sub_80330EC  ; XREF OUT: 0x080330EC:sub_80330EC
  08032F7E  0428              CMP     R0, #4
  08032F80  2CD1              BNE     loc_8032FDC  ; XREF OUT: 0x08032FDC:loc_8032FDC
  08032F82  306C              LDR     R0, [R6,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032F84  40F00100          ORR.W   R0, R0, #1
  08032F88  3064              STR     R0, [R6,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032F8A  DFF81801          LDR.W   R0, =word_8080000  ; XREF OUT: 0x080330A4:off_80330A4, 0x08080000:word_8080000
  08032F8E  0090              STR     R0, [SP,#0x18+var_18]
  08032F90  200C              LSRS    R0, R4, #0x10
  08032F92  0099              LDR     R1, [SP,#0x18+var_18]
  08032F94  0880              STRH    R0, [R1]  ; XREF OUT: 0x08080000:word_8080000
  08032F96  4FF40050          MOV.W   R0, #0x2000
  08032F9A  00F0A7F8          BL      sub_80330EC  ; XREF OUT: 0x080330EC:sub_80330EC
  08032F9E  1DE0              B       loc_8032FDC  ; XREF OUT: 0x08032FDC:loc_8032FDC
loc_8032FA0:
  ; XREF IN: 0x08032F44(Code_Near_Jump)
  08032FA0  4FF40050          MOV.W   R0, #0x2000
  08032FA4  00F0A2F8          BL      sub_80330EC  ; XREF OUT: 0x080330EC:sub_80330EC
  08032FA8  0428              CMP     R0, #4
  08032FAA  1AD1              BNE     locret_8032FE2  ; XREF OUT: 0x08032FE2:locret_8032FE2
  08032FAC  DFF8E460          LDR.W   R6, =FLASH_CR  ; XREF OUT: 0x08033094:off_8033094, 0x40022010:FLASH_CR
  08032FB0  306C              LDR     R0, [R6,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032FB2  40F00100          ORR.W   R0, R0, #1
  08032FB6  3064              STR     R0, [R6,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032FB8  2C80              STRH    R4, [R5]
  08032FBA  4FF40050          MOV.W   R0, #0x2000
  08032FBE  00F095F8          BL      sub_80330EC  ; XREF OUT: 0x080330EC:sub_80330EC
  08032FC2  41F6FE77          MOVW    R7, #0x1FFE
  08032FC6  0428              CMP     R0, #4
  08032FC8  08D1              BNE     loc_8032FDC  ; XREF OUT: 0x08032FDC:loc_8032FDC
  08032FCA  A81C              ADDS    R0, R5, #2
  08032FCC  0090              STR     R0, [SP,#0x18+var_18]
  08032FCE  200C              LSRS    R0, R4, #0x10
  08032FD0  0099              LDR     R1, [SP,#0x18+var_18]
  08032FD2  0880              STRH    R0, [R1]
  08032FD4  4FF40050          MOV.W   R0, #0x2000
  08032FD8  00F088F8          BL      sub_80330EC  ; XREF OUT: 0x080330EC:sub_80330EC
loc_8032FDC:
  ; XREF IN: 0x08032F80(Code_Near_Jump), 0x08032F9E(Code_Near_Jump), 0x08032FC8(Code_Near_Jump)
  08032FDC  316C              LDR     R1, [R6,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032FDE  3940              ANDS    R1, R7
  08032FE0  3164              STR     R1, [R6,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
locret_8032FE2:
  ; XREF IN: 0x08032F04(Code_Near_Jump), 0x08032FAA(Code_Near_Jump)
  08032FE2  F2BD              POP     {R1,R4-R7,PC}
