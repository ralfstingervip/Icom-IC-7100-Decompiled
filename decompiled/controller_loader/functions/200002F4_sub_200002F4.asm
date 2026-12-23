; ============================================================================
; Function: sub_200002F4
; Address:  0x200002F4 - 0x20000304 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0x2000009E (sub_2000007E) [Code_Near_Call]
; ============================================================================

sub_200002F4:
  ; XREF IN: 0x2000009E(Code_Near_Call)
  200002F4  3448              LDR     R0, =FLASH_KEYR  ; XREF OUT: 0x200003C8:off_200003C8, 0x40022004:FLASH_KEYR
  200002F6  3549              LDR     R1, =0x45670123  ; XREF OUT: 0x200003CC:dword_200003CC
  200002F8  0160              STR     R1, [R0]  ; XREF OUT: 0x40022004:FLASH_KEYR
  200002FA  354A              LDR     R2, =0xCDEF89AB  ; XREF OUT: 0x200003D0:dword_200003D0
  200002FC  0260              STR     R2, [R0]  ; XREF OUT: 0x40022004:FLASH_KEYR
  200002FE  0164              STR     R1, [R0,#(FLASH_KEYR2 - 0x40022004)]  ; XREF OUT: 0x40022044:FLASH_KEYR2
  20000300  0264              STR     R2, [R0,#(FLASH_KEYR2 - 0x40022004)]  ; XREF OUT: 0x40022044:FLASH_KEYR2
  20000302  7047              BX      LR
