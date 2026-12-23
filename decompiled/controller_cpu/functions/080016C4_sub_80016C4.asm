; ============================================================================
; Function: sub_80016C4
; Address:  0x080016C4 - 0x080016DC (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0x0800181C (sub_800180C) [Code_Near_Call]
; ============================================================================

sub_80016C4:
  ; XREF IN: 0x0800149C(Data_Offset)
  080016C4  A709              LSRS    R7, R4, #6
  080016C6  0020              MOVS    R0, #0
  080016C8  A109              LSRS    R1, R4, #6
  080016CA  0020              MOVS    R0, #0
loc_80016CC:
  ; XREF IN: 0x0800181C(Code_Near_Call)
  080016CC  3848              LDR     R0, =FLASH_KEYR  ; XREF OUT: 0x080017B0:off_80017B0, 0x40022004:FLASH_KEYR
  080016CE  3949              LDR     R1, =0x45670123  ; XREF OUT: 0x080017B4:dword_80017B4
  080016D0  0160              STR     R1, [R0]  ; XREF OUT: 0x40022004:FLASH_KEYR
  080016D2  394A              LDR     R2, =0xCDEF89AB  ; XREF OUT: 0x080017B8:dword_80017B8
  080016D4  0260              STR     R2, [R0]  ; XREF OUT: 0x40022004:FLASH_KEYR
  080016D6  0164              STR     R1, [R0,#(FLASH_KEYR2 - 0x40022004)]  ; XREF OUT: 0x40022044:FLASH_KEYR2
  080016D8  0264              STR     R2, [R0,#(FLASH_KEYR2 - 0x40022004)]  ; XREF OUT: 0x40022044:FLASH_KEYR2
  080016DA  7047              BX      LR
