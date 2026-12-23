; ============================================================================
; Function: sub_80016F0
; Address:  0x080016F0 - 0x0800175E (size=110 bytes, chunks=1)
; Callers (1):
;   <- 0x0800183E (sub_800180C) [Code_Near_Call]
; Callees (2):
;   -> 0x080017CC (sub_80017CC) [Code_Near_Call]
;   -> 0x080017EC (sub_80017EC) [Code_Near_Call]
; ============================================================================

sub_80016F0:
  ; XREF IN: 0x0800183E(Code_Near_Call)
  080016F0  38B5              PUSH    {R3-R5,LR}
  080016F2  0546              MOV     R5, R0
  080016F4  3248              LDR     R0, =(word_807FFFE+1)  ; XREF OUT: 0x080017C0:off_80017C0, 0x0807FFFF
  080016F6  8542              CMP     R5, R0
  080016F8  4FF43020          MOV.W   R0, #0xB0000
  080016FC  17D2              BCS     loc_800172E  ; XREF OUT: 0x0800172E:loc_800172E
  080016FE  00F065F8          BL      sub_80017CC  ; XREF OUT: 0x080017CC:sub_80017CC
  08001702  0428              CMP     R0, #4
  08001704  2AD1              BNE     locret_800175C  ; XREF OUT: 0x0800175C:locret_800175C
  08001706  2D4C              LDR     R4, =FLASH_CR  ; XREF OUT: 0x080017BC:off_80017BC, 0x40022010:FLASH_CR
  08001708  2068              LDR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  0800170A  40F00200          ORR.W   R0, R0, #2
  0800170E  2060              STR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08001710  6560              STR     R5, [R4,#(FLASH_AR - 0x40022010)]  ; XREF OUT: 0x40022014:FLASH_AR
  08001712  2068              LDR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08001714  40F04000          ORR.W   R0, R0, #0x40 ; '@'
  08001718  2060              STR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  0800171A  4FF43020          MOV.W   R0, #0xB0000
  0800171E  00F055F8          BL      sub_80017CC  ; XREF OUT: 0x080017CC:sub_80017CC
  08001722  2168              LDR     R1, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08001724  41F6FD72          MOVW    R2, #0x1FFD
  08001728  1140              ANDS    R1, R2
  0800172A  2160              STR     R1, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  0800172C  32BD              POP     {R1,R4,R5,PC}
loc_800172E:
  ; XREF IN: 0x080016FC(Code_Near_Jump)
  0800172E  00F05DF8          BL      sub_80017EC  ; XREF OUT: 0x080017EC:sub_80017EC
  08001732  0428              CMP     R0, #4
  08001734  12D1              BNE     locret_800175C  ; XREF OUT: 0x0800175C:locret_800175C
  08001736  214C              LDR     R4, =FLASH_CR  ; XREF OUT: 0x080017BC:off_80017BC, 0x40022010:FLASH_CR
  08001738  206C              LDR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  0800173A  40F00200          ORR.W   R0, R0, #2
  0800173E  2064              STR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08001740  6564              STR     R5, [R4,#(FLASH_AR2 - 0x40022010)]  ; XREF OUT: 0x40022054:FLASH_AR2
  08001742  206C              LDR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08001744  40F04000          ORR.W   R0, R0, #0x40 ; '@'
  08001748  2064              STR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  0800174A  4FF43020          MOV.W   R0, #0xB0000
  0800174E  00F04DF8          BL      sub_80017EC  ; XREF OUT: 0x080017EC:sub_80017EC
  08001752  216C              LDR     R1, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08001754  41F6FD72          MOVW    R2, #0x1FFD
  08001758  1140              ANDS    R1, R2
  0800175A  2164              STR     R1, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
locret_800175C:
  ; XREF IN: 0x08001704(Code_Near_Jump), 0x08001734(Code_Near_Jump)
  0800175C  32BD              POP     {R1,R4,R5,PC}
