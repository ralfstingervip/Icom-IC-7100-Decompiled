; ============================================================================
; Function: sub_800175E
; Address:  0x0800175E - 0x0800176C (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0x08001822 (sub_800180C) [Code_Near_Call]
; ============================================================================

sub_800175E:
  ; XREF IN: 0x08001822(Code_Near_Call)
  0800175E  1949              LDR     R1, =FLASH_SR  ; XREF OUT: 0x080017C4:off_80017C4, 0x4002200C:FLASH_SR
  08001760  0028              CMP     R0, #0
  08001762  01D5              BPL     loc_8001768  ; XREF OUT: 0x08001768:loc_8001768
  08001764  0864              STR     R0, [R1,#(FLASH_SR2 - 0x4002200C)]  ; XREF OUT: 0x4002204C:FLASH_SR2
  08001766  7047              BX      LR
loc_8001768:
  ; XREF IN: 0x08001762(Code_Near_Jump)
  08001768  0860              STR     R0, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  0800176A  7047              BX      LR
