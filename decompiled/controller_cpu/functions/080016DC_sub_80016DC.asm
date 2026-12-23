; ============================================================================
; Function: sub_80016DC
; Address:  0x080016DC - 0x080016F0 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0x0800184A (sub_800180C) [Code_Near_Call]
; ============================================================================

sub_80016DC:
  ; XREF IN: 0x0800184A(Code_Near_Call)
  080016DC  3748              LDR     R0, =FLASH_CR  ; XREF OUT: 0x080017BC:off_80017BC, 0x40022010:FLASH_CR
  080016DE  0168              LDR     R1, [R0]  ; XREF OUT: 0x40022010:FLASH_CR
  080016E0  41F08001          ORR.W   R1, R1, #0x80
  080016E4  0160              STR     R1, [R0]  ; XREF OUT: 0x40022010:FLASH_CR
  080016E6  016C              LDR     R1, [R0,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  080016E8  41F08001          ORR.W   R1, R1, #0x80
  080016EC  0164              STR     R1, [R0,#(FLASH_CR2 - 0x40022010)]  ; XREF OUT: 0x40022050:FLASH_CR2
  080016EE  7047              BX      LR
