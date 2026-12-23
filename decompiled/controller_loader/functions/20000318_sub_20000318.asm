; ============================================================================
; Function: sub_20000318
; Address:  0x20000318 - 0x20000374 (size=92 bytes, chunks=1)
; Callers (1):
;   <- 0x200000B0 (sub_2000007E) [Code_Near_Call]
; Callees (3):
;   -> 0x200003E4 (sub_200003E4) [Code_Near_Call]
;   -> 0x20000400 (sub_20000400) [Code_Near_Call]
;   -> 0x20000420 (sub_20000420) [Code_Near_Call]
; ============================================================================

sub_20000318:
  ; XREF IN: 0x200000B0(Code_Near_Call)
  20000318  70B5              PUSH    {R4-R6,LR}
  2000031A  0546              MOV     R5, R0
  2000031C  0E46              MOV     R6, R1
  2000031E  4FF40050          MOV.W   R0, #0x2000
  20000322  00F05FF8          BL      sub_200003E4  ; XREF OUT: 0x200003E4:sub_200003E4
  20000326  2C49              LDR     R1, =unk_807FFFF  ; XREF OUT: 0x0807FFFF:unk_807FFFF, 0x200003D8:off_200003D8
  20000328  8D42              CMP     R5, R1
  2000032A  11D2              BCS     loc_20000350  ; XREF OUT: 0x20000350:loc_20000350
  2000032C  0428              CMP     R0, #4
  2000032E  20D1              BNE     locret_20000372  ; XREF OUT: 0x20000372:locret_20000372
  20000330  284C              LDR     R4, =FLASH_CR  ; XREF OUT: 0x200003D4:off_200003D4, 0x40022010:FLASH_CR
  20000332  2068              LDR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  20000334  40F00100          ORR.W   R0, R0, #1
  20000338  2060              STR     R0, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  2000033A  2E80              STRH    R6, [R5]
  2000033C  4FF40050          MOV.W   R0, #0x2000
  20000340  00F05EF8          BL      sub_20000400  ; XREF OUT: 0x20000400:sub_20000400
  20000344  2168              LDR     R1, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  20000346  41F6FE72          MOVW    R2, #0x1FFE
  2000034A  1140              ANDS    R1, R2
  2000034C  2160              STR     R1, [R4]  ; XREF OUT: 0x40022010:FLASH_CR
  2000034E  70BD              POP     {R4-R6,PC}
loc_20000350:
  ; XREF IN: 0x2000032A(Code_Near_Jump)
  20000350  0428              CMP     R0, #4
  20000352  0ED1              BNE     locret_20000372  ; XREF OUT: 0x20000372:locret_20000372
  20000354  1F4C              LDR     R4, =FLASH_CR  ; XREF OUT: 0x200003D4:off_200003D4, 0x40022010:FLASH_CR
  20000356  206C              LDR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  20000358  40F00100          ORR.W   R0, R0, #1
  2000035C  2064              STR     R0, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  2000035E  2E80              STRH    R6, [R5]
  20000360  4FF40050          MOV.W   R0, #0x2000
  20000364  00F05CF8          BL      sub_20000420  ; XREF OUT: 0x20000420:sub_20000420
  20000368  216C              LDR     R1, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  2000036A  41F6FE72          MOVW    R2, #0x1FFE
  2000036E  1140              ANDS    R1, R2
  20000370  2164              STR     R1, [R4,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
locret_20000372:
  ; XREF IN: 0x2000032E(Code_Near_Jump), 0x20000352(Code_Near_Jump)
  20000372  70BD              POP     {R4-R6,PC}
