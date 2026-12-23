; ============================================================================
; Function: sub_8032E74
; Address:  0x08032E74 - 0x08032EE8 (size=116 bytes, chunks=1)
; Callers (1):
;   <- 0x08030FB4 (sub_8030E6A) [Code_Near_Call]
; Callees (2):
;   -> 0x080330CC (sub_80330CC) [Code_Near_Call]
;   -> 0x080330EC (sub_80330EC) [Code_Near_Call]
; ============================================================================

sub_8032E74:
  ; XREF IN: 0x08030FB4(Code_Near_Call)
  08032E74  38B5              PUSH    {R3-R5,LR}
  08032E76  0546              MOV     R5, R0
  08032E78  DFF81C02          LDR.W   R0, =(word_807FFFE+1)  ; XREF OUT: 0x08033098:off_8033098, 0x0807FFFF
  08032E7C  8542              CMP     R5, R0
  08032E7E  4FF43020          MOV.W   R0, #0xB0000
  08032E82  18D2              BCS     loc_8032EB6  ; XREF OUT: 0x08032EB6:loc_8032EB6
  08032E84  00F022F9          BL      sub_80330CC  ; XREF OUT: 0x080330CC:sub_80330CC
  08032E88  0428              CMP     R0, #4
  08032E8A  2CD1              BNE     locret_8032EE6  ; XREF OUT: 0x08032EE6:locret_8032EE6
  08032E8C  DFF80442          LDR.W   R4, =FLASH_CR  ; XREF OUT: 0x08033094:off_8033094, 0x40022010:FLASH_CR
  08032E90  2068              LDR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08032E92  40F00200          ORR.W   R0, R0, #2
  08032E96  2060              STR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08032E98  6560              STR     R5, [R4,#(FLASH_AR - 0x40022010)]  ; XREF OUT: 0x40022014:FLASH_AR
  08032E9A  2068              LDR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08032E9C  40F04000          ORR.W   R0, R0, #0x40 ; '@'
  08032EA0  2060              STR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08032EA2  4FF43020          MOV.W   R0, #0xB0000
  08032EA6  00F011F9          BL      sub_80330CC  ; XREF OUT: 0x080330CC:sub_80330CC
  08032EAA  2168              LDR     R1, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08032EAC  41F6FD72          MOVW    R2, #0x1FFD
  08032EB0  1140              ANDS    R1, R2
  08032EB2  2160              STR     R1, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08032EB4  32BD              POP     {R1,R4,R5,PC}
loc_8032EB6:
  ; XREF IN: 0x08032E82(Code_Near_Jump)
  08032EB6  00F019F9          BL      sub_80330EC  ; XREF OUT: 0x080330EC:sub_80330EC
  08032EBA  0428              CMP     R0, #4
  08032EBC  13D1              BNE     locret_8032EE6  ; XREF OUT: 0x08032EE6:locret_8032EE6
  08032EBE  DFF8D441          LDR.W   R4, =FLASH_CR  ; XREF OUT: 0x08033094:off_8033094, 0x40022010:FLASH_CR
  08032EC2  206C              LDR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032EC4  40F00200          ORR.W   R0, R0, #2
  08032EC8  2064              STR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032ECA  6564              STR     R5, [R4,#(FLASH_AR2 - 0x40022010)]  ; XREF OUT: 0x40022054:FLASH_AR2
  08032ECC  206C              LDR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032ECE  40F04000          ORR.W   R0, R0, #0x40 ; '@'
  08032ED2  2064              STR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032ED4  4FF43020          MOV.W   R0, #0xB0000
  08032ED8  00F008F9          BL      sub_80330EC  ; XREF OUT: 0x080330EC:sub_80330EC
  08032EDC  216C              LDR     R1, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032EDE  41F6FD72          MOVW    R2, #0x1FFD
  08032EE2  1140              ANDS    R1, R2
  08032EE4  2164              STR     R1, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
locret_8032EE6:
  ; XREF IN: 0x08032E8A(Code_Near_Jump), 0x08032EBC(Code_Near_Jump)
  08032EE6  32BD              POP     {R1,R4,R5,PC}
