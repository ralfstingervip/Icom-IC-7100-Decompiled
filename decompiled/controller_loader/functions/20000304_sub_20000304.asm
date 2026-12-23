; ============================================================================
; Function: sub_20000304
; Address:  0x20000304 - 0x20000318 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0x200000C0 (sub_2000007E) [Code_Near_Call]
; ============================================================================

sub_20000304:
  ; XREF IN: 0x200000C0(Code_Near_Call)
  20000304  3348              LDR     R0, =FLASH_CR  ; XREF OUT: 0x200003D4:off_200003D4, 0x40022010:FLASH_CR
  20000306  0168              LDR     R1, [R0]  ; XREF OUT: 0x40022010:FLASH_CR
  20000308  41F08001          ORR.W   R1, R1, #0x80
  2000030C  0160              STR     R1, [R0]  ; XREF OUT: 0x40022010:FLASH_CR
  2000030E  016C              LDR     R1, [R0,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  20000310  41F08001          ORR.W   R1, R1, #0x80
  20000314  0164              STR     R1, [R0,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  20000316  7047              BX      LR
