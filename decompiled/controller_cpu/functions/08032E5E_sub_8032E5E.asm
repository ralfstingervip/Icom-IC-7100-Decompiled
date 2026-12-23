; ============================================================================
; Function: sub_8032E5E
; Address:  0x08032E5E - 0x08032E74 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x08031036 (sub_8030E6A) [Code_Near_Call]
; ============================================================================

sub_8032E5E:
  ; XREF IN: 0x08031036(Code_Near_Call)
  08032E5E  DFF83402          LDR.W   R0, =FLASH_CR  ; XREF OUT: 0x08033094:off_8033094, 0x40022010:FLASH_CR
  08032E62  0168              LDR     R1, [R0]  ; XREF OUT: 0x40022010:FLASH_CR
  08032E64  41F08001          ORR.W   R1, R1, #0x80
  08032E68  0160              STR     R1, [R0]  ; XREF OUT: 0x40022010:FLASH_CR
  08032E6A  016C              LDR     R1, [R0,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032E6C  41F08001          ORR.W   R1, R1, #0x80
  08032E70  0164              STR     R1, [R0,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  08032E72  7047              BX      LR
