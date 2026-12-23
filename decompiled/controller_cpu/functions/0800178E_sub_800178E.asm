; ============================================================================
; Function: sub_800178E
; Address:  0x0800178E - 0x080017B0 (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0x080017F0 (sub_80017EC) [Code_Near_Call]
;   <- 0x080017F8 (sub_80017EC) [Code_Near_Call]
; ============================================================================

sub_800178E:
  ; XREF IN: 0x080017F0(Code_Near_Call), 0x080017F8(Code_Near_Call)
  0800178E  0420              MOVS    R0, #4
  08001790  0D49              LDR     R1, =FLASH_SR2  ; XREF OUT: 0x080017C8:off_80017C8, 0x4002204C:FLASH_SR2
  08001792  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002204C:FLASH_SR2
  08001794  D207              LSLS    R2, R2, #0x1F
  08001796  01D5              BPL     loc_800179C  ; XREF OUT: 0x0800179C:loc_800179C
  08001798  0120              MOVS    R0, #1
  0800179A  7047              BX      LR
loc_800179C:
  ; XREF IN: 0x08001796(Code_Near_Jump)
  0800179C  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002204C:FLASH_SR2
  0800179E  5207              LSLS    R2, R2, #0x1D
  080017A0  01D5              BPL     loc_80017A6  ; XREF OUT: 0x080017A6:loc_80017A6
  080017A2  0220              MOVS    R0, #2
  080017A4  7047              BX      LR
loc_80017A6:
  ; XREF IN: 0x080017A0(Code_Near_Jump)
  080017A6  0968              LDR     R1, [R1]  ; XREF OUT: 0x4002204C:FLASH_SR2
  080017A8  C906              LSLS    R1, R1, #0x1B
  080017AA  48BF              IT MI
  080017AC  0320              MOVMI   R0, #3
  080017AE  7047              BX      LR
