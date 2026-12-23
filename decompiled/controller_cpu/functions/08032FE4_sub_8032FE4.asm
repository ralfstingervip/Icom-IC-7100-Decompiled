; ============================================================================
; Function: sub_8032FE4
; Address:  0x08032FE4 - 0x08033040 (size=92 bytes, chunks=1)
; Callers (8):
;   <- 0x08030FBE (sub_8030E6A) [Code_Near_Call]
;   <- 0x08030FCA (sub_8030E6A) [Code_Near_Call]
;   <- 0x08030FD6 (sub_8030E6A) [Code_Near_Call]
;   <- 0x08030FE2 (sub_8030E6A) [Code_Near_Call]
;   <- 0x08030FEC (sub_8030E6A) [Code_Near_Call]
;   <- 0x08030FF6 (sub_8030E6A) [Code_Near_Call]
;   <- 0x08031000 (sub_8030E6A) [Code_Near_Call]
;   <- 0x0803100A (sub_8030E6A) [Code_Near_Call]
; Callees (3):
;   -> 0x080330B0 (sub_80330B0) [Code_Near_Call]
;   -> 0x080330CC (sub_80330CC) [Code_Near_Call]
;   -> 0x080330EC (sub_80330EC) [Code_Near_Call]
; ============================================================================

sub_8032FE4:
  ; XREF IN: 0x08030FBE(Code_Near_Call), 0x08030FCA(Code_Near_Call), 0x08030FD6(Code_Near_Call), 0x08030FE2(Code_Near_Call), 0x08030FEC(Code_Near_Call), 0x08030FF6(Code_Near_Call), 0x08031000(Code_Near_Call), 0x0803100A(Code_Near_Call)
  08032FE4  70B5              PUSH    {R4-R6,LR}
  08032FE6  0546              MOV     R5, R0
  08032FE8  0E46              MOV     R6, R1
  08032FEA  4FF40050          MOV.W   R0, #0x2000
  08032FEE  00F05FF8          BL      sub_80330B0  ; XREF OUT: 0x080330B0:sub_80330B0
  08032FF2  2949              LDR     R1, =(word_807FFFE+1)  ; XREF OUT: 0x08033098:off_8033098, 0x0807FFFF
  08032FF4  8D42              CMP     R5, R1
  08032FF6  11D2              BCS     loc_803301C  ; XREF OUT: 0x0803301C:loc_803301C
  08032FF8  0428              CMP     R0, #4
  08032FFA  20D1              BNE     locret_803303E  ; XREF OUT: 0x0803303E:locret_803303E
  08032FFC  254C              LDR     R4, =FLASH_CR  ; XREF OUT: 0x08033094:off_8033094, 0x40022010:FLASH_CR
  08032FFE  2068              LDR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08033000  40F00100          ORR.W   R0, R0, #1
  08033004  2060              STR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08033006  2E80              STRH    R6, [R5]
  08033008  4FF40050          MOV.W   R0, #0x2000
  0803300C  00F05EF8          BL      sub_80330CC  ; XREF OUT: 0x080330CC:sub_80330CC
  08033010  2168              LDR     R1, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  08033012  41F6FE72          MOVW    R2, #0x1FFE
  08033016  1140              ANDS    R1, R2
  08033018  2160              STR     R1, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  0803301A  70BD              POP     {R4-R6,PC}
loc_803301C:
  ; XREF IN: 0x08032FF6(Code_Near_Jump)
  0803301C  0428              CMP     R0, #4
  0803301E  0ED1              BNE     locret_803303E  ; XREF OUT: 0x0803303E:locret_803303E
  08033020  1C4C              LDR     R4, =FLASH_CR  ; XREF OUT: 0x08033094:off_8033094, 0x40022010:FLASH_CR
  08033022  206C              LDR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08033024  40F00100          ORR.W   R0, R0, #1
  08033028  2064              STR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  0803302A  2E80              STRH    R6, [R5]
  0803302C  4FF40050          MOV.W   R0, #0x2000
  08033030  00F05CF8          BL      sub_80330EC  ; XREF OUT: 0x080330EC:sub_80330EC
  08033034  216C              LDR     R1, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08033036  41F6FE72          MOVW    R2, #0x1FFE
  0803303A  1140              ANDS    R1, R2
  0803303C  2164              STR     R1, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
locret_803303E:
  ; XREF IN: 0x08032FFA(Code_Near_Jump), 0x0803301E(Code_Near_Jump)
  0803303E  70BD              POP     {R4-R6,PC}
