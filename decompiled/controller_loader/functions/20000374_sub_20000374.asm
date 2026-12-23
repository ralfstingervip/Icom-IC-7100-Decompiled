; ============================================================================
; Function: sub_20000374
; Address:  0x20000374 - 0x20000382 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0x200000A4 (sub_2000007E) [Code_Near_Call]
; ============================================================================

sub_20000374:
  ; XREF IN: 0x200000A4(Code_Near_Call)
  20000374  1949              LDR     R1, =FLASH_SR  ; XREF OUT: 0x200003DC:off_200003DC, 0x4002200C:FLASH_SR
  20000376  0028              CMP     R0, #0
  20000378  01D5              BPL     loc_2000037E  ; XREF OUT: 0x2000037E:loc_2000037E
  2000037A  0864              STR     R0, [R1,#(FLASH_SR2 - 0x4002200C)]  ; XREF OUT: 0x4002204C:FLASH_SR2
  2000037C  7047              BX      LR
loc_2000037E:
  ; XREF IN: 0x20000378(Code_Near_Jump)
  2000037E  0860              STR     R0, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  20000380  7047              BX      LR
