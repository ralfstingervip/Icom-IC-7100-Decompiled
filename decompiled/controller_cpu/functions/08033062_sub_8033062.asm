; ============================================================================
; Function: sub_8033062
; Address:  0x08033062 - 0x08033084 (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0x080330F0 (sub_80330EC) [Code_Near_Call]
;   <- 0x080330F8 (sub_80330EC) [Code_Near_Call]
; ============================================================================

sub_8033062:
  ; XREF IN: 0x080330F0(Code_Near_Call), 0x080330F8(Code_Near_Call)
  08033062  0420              MOVS    R0, #4
  08033064  1149              LDR     R1, =FLASH_SR2  ; XREF OUT: 0x080330AC:off_80330AC, 0x4002204C:FLASH_SR2
  08033066  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002204C:FLASH_SR2
  08033068  D207              LSLS    R2, R2, #0x1F
  0803306A  01D5              BPL     loc_8033070  ; XREF OUT: 0x08033070:loc_8033070
  0803306C  0120              MOVS    R0, #1
  0803306E  7047              BX      LR
loc_8033070:
  ; XREF IN: 0x0803306A(Code_Near_Jump)
  08033070  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002204C:FLASH_SR2
  08033072  5207              LSLS    R2, R2, #0x1D
  08033074  01D5              BPL     loc_803307A  ; XREF OUT: 0x0803307A:loc_803307A
  08033076  0220              MOVS    R0, #2
  08033078  7047              BX      LR
loc_803307A:
  ; XREF IN: 0x08033074(Code_Near_Jump)
  0803307A  0968              LDR     R1, [R1]  ; XREF OUT: 0x4002204C:FLASH_SR2
  0803307C  C906              LSLS    R1, R1, #0x1B
  0803307E  48BF              IT MI
  08033080  0320              MOVMI   R0, #3
  08033082  7047              BX      LR
