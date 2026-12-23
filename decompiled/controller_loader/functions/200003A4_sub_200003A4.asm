; ============================================================================
; Function: sub_200003A4
; Address:  0x200003A4 - 0x200003C6 (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0x20000424 (sub_20000420) [Code_Near_Call]
;   <- 0x2000042C (sub_20000420) [Code_Near_Call]
; ============================================================================

sub_200003A4:
  ; XREF IN: 0x20000424(Code_Near_Call), 0x2000042C(Code_Near_Call)
  200003A4  0420              MOVS    R0, #4
  200003A6  0E49              LDR     R1, =FLASH_SR2  ; XREF OUT: 0x200003E0:off_200003E0, 0x4002204C:FLASH_SR2
  200003A8  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002204C:FLASH_SR2
  200003AA  D207              LSLS    R2, R2, #0x1F
  200003AC  01D5              BPL     loc_200003B2  ; XREF OUT: 0x200003B2:loc_200003B2
  200003AE  0120              MOVS    R0, #1
  200003B0  7047              BX      LR
loc_200003B2:
  ; XREF IN: 0x200003AC(Code_Near_Jump)
  200003B2  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002204C:FLASH_SR2
  200003B4  5207              LSLS    R2, R2, #0x1D
  200003B6  01D5              BPL     loc_200003BC  ; XREF OUT: 0x200003BC:loc_200003BC
  200003B8  0220              MOVS    R0, #2
  200003BA  7047              BX      LR
loc_200003BC:
  ; XREF IN: 0x200003B6(Code_Near_Jump)
  200003BC  0968              LDR     R1, [R1]  ; XREF OUT: 0x4002204C:FLASH_SR2
  200003BE  C906              LSLS    R1, R1, #0x1B
  200003C0  48BF              IT MI
  200003C2  0320              MOVMI   R0, #3
  200003C4  7047              BX      LR
