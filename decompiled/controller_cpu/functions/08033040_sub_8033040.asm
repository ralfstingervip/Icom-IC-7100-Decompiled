; ============================================================================
; Function: sub_8033040
; Address:  0x08033040 - 0x08033062 (size=34 bytes, chunks=1)
; Callers (4):
;   <- 0x080330B4 (sub_80330B0) [Code_Near_Call]
;   <- 0x080330BC (sub_80330B0) [Code_Near_Call]
;   <- 0x080330D0 (sub_80330CC) [Code_Near_Call]
;   <- 0x080330D8 (sub_80330CC) [Code_Near_Call]
; ============================================================================

sub_8033040:
  ; XREF IN: 0x080330B4(Code_Near_Call), 0x080330BC(Code_Near_Call), 0x080330D0(Code_Near_Call), 0x080330D8(Code_Near_Call)
  08033040  0420              MOVS    R0, #4
  08033042  1949              LDR     R1, =FLASH_SR  ; XREF OUT: 0x080330A8:off_80330A8, 0x4002200C:FLASH_SR
  08033044  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  08033046  D207              LSLS    R2, R2, #0x1F
  08033048  01D5              BPL     loc_803304E  ; XREF OUT: 0x0803304E:loc_803304E
  0803304A  0120              MOVS    R0, #1
  0803304C  7047              BX      LR
loc_803304E:
  ; XREF IN: 0x08033048(Code_Near_Jump)
  0803304E  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  08033050  5207              LSLS    R2, R2, #0x1D
  08033052  01D5              BPL     loc_8033058  ; XREF OUT: 0x08033058:loc_8033058
  08033054  0220              MOVS    R0, #2
  08033056  7047              BX      LR
loc_8033058:
  ; XREF IN: 0x08033052(Code_Near_Jump)
  08033058  0968              LDR     R1, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  0803305A  C906              LSLS    R1, R1, #0x1B
  0803305C  48BF              IT MI
  0803305E  0320              MOVMI   R0, #3
  08033060  7047              BX      LR
