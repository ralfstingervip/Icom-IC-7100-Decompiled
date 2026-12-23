; ============================================================================
; Function: sub_8032E48
; Address:  0x08032E48 - 0x08032E5E (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x08030FAA (sub_8030E6A) [Code_Near_Call]
; ============================================================================

sub_8032E48:
  ; XREF IN: 0x08030FAA(Code_Near_Call)
  08032E48  DFF83C02          LDR.W   R0, =FLASH_KEYR  ; XREF OUT: 0x08033088:off_8033088, 0x40022004:FLASH_KEYR
  08032E4C  DFF83C12          LDR.W   R1, =0x45670123  ; XREF OUT: 0x0803308C:dword_803308C
  08032E50  0160              STR     R1, [R0]  ; XREF OUT: 0x40022004:FLASH_KEYR
  08032E52  DFF83C22          LDR.W   R2, =0xCDEF89AB  ; XREF OUT: 0x08033090:dword_8033090
  08032E56  0260              STR     R2, [R0]  ; XREF OUT: 0x40022004:FLASH_KEYR
  08032E58  0164              STR     R1, [R0,#(FLASH_KEYR2 - 0x40022004)]  ; XREF OUT: 0x40022044:FLASH_KEYR2
  08032E5A  0264              STR     R2, [R0,#(FLASH_KEYR2 - 0x40022004)]  ; XREF OUT: 0x40022044:FLASH_KEYR2
  08032E5C  7047              BX      LR
