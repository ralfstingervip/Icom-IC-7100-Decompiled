; ============================================================================
; Function: sub_800176C
; Address:  0x0800176C - 0x0800178E (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0x080017D0 (sub_80017CC) [Code_Near_Call]
;   <- 0x080017D8 (sub_80017CC) [Code_Near_Call]
; ============================================================================

sub_800176C:
  ; XREF IN: 0x080017D0(Code_Near_Call), 0x080017D8(Code_Near_Call)
  0800176C  0420              MOVS    R0, #4
  0800176E  1549              LDR     R1, =FLASH_SR  ; XREF OUT: 0x080017C4:off_80017C4, 0x4002200C:FLASH_SR
  08001770  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  08001772  D207              LSLS    R2, R2, #0x1F
  08001774  01D5              BPL     loc_800177A  ; XREF OUT: 0x0800177A:loc_800177A
  08001776  0120              MOVS    R0, #1
  08001778  7047              BX      LR
loc_800177A:
  ; XREF IN: 0x08001774(Code_Near_Jump)
  0800177A  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  0800177C  5207              LSLS    R2, R2, #0x1D
  0800177E  01D5              BPL     loc_8001784  ; XREF OUT: 0x08001784:loc_8001784
  08001780  0220              MOVS    R0, #2
  08001782  7047              BX      LR
loc_8001784:
  ; XREF IN: 0x0800177E(Code_Near_Jump)
  08001784  0968              LDR     R1, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  08001786  C906              LSLS    R1, R1, #0x1B
  08001788  48BF              IT MI
  0800178A  0320              MOVMI   R0, #3
  0800178C  7047              BX      LR
